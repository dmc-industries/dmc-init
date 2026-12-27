<#
.SYNOPSIS
    Install dotfiles (Vim and Emacs) and set up the Caps Lock/Ctrl swap on Windows.

.DESCRIPTION
    Copies the Windows-relevant files from .\dotfiles into $HOME.
    Bash-only files (bashrc, bash_profile) are intentionally skipped.

    Existing files that differ from the repo are moved to
    ~\.dotfiles-backup\<timestamp>\ before being replaced.

    Native Windows Vim uses:
      vimrc                   -> ~\_vimrc
      vim\colors\hercules.vim -> ~\vimfiles\colors\hercules.vim

    Emacs keeps its usual layout:
      emacs.d\init.el                  -> ~\.emacs.d\init.el
      emacs.d\themes\hercules-theme.el -> ~\.emacs.d\themes\hercules-theme.el

    By default this also swaps Caps Lock and Left Ctrl system-wide using the
    Scancode Map value under:
      HKLM\SYSTEM\CurrentControlSet\Control\Keyboard Layout
    That registry write needs an elevated PowerShell, and the swap takes effect
    after logging off or restarting Windows.

.PARAMETER DryRun
    Show what would be changed without modifying any files or the registry.

.PARAMETER SkipKeyboardRemap
    Do not touch the Caps Lock <-> Left Ctrl scancode mapping.

.EXAMPLE
    # Run from an elevated PowerShell to install dotfiles and swap Caps Lock/Ctrl
    .\setup.ps1

.EXAMPLE
    .\setup.ps1 -DryRun
    Preview which files and registry changes would be made.

.EXAMPLE
    .\setup.ps1 -SkipKeyboardRemap
    Install only the dotfiles.
#>
[CmdletBinding()]
param(
    [switch]$DryRun,
    [switch]$SkipKeyboardRemap
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$DotfilesDir = Join-Path -Path $PSScriptRoot -ChildPath 'dotfiles'
$HomeDir = $HOME
$BackupRoot = Join-Path -Path $HomeDir -ChildPath '.dotfiles-backup'

# Source paths are relative to dotfiles\; targets are relative to $HOME.
# Bash files (bashrc, bash_profile) are deliberately left out on Windows.
$FileMap = @(
    @{ Source = 'vimrc'; Target = '_vimrc' }
    @{ Source = 'vim\colors\hercules.vim'; Target = 'vimfiles\colors\hercules.vim' }
    @{ Source = 'emacs.d\init.el'; Target = '.emacs.d\init.el' }
    @{ Source = 'emacs.d\themes\hercules-theme.el'; Target = '.emacs.d\themes\hercules-theme.el' }
)

# Scancode Map: Caps Lock (0x3A) <-> Left Ctrl (0x1D).
# Layout: 8 zero bytes, 4-byte entry count (2 mappings + terminator), mappings, terminator.
$KeyboardLayoutKey = 'SYSTEM\CurrentControlSet\Control\Keyboard Layout'
$CapsCtrlScancodeMap = [byte[]]@(
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00,
    0x3A, 0x00, 0x1D, 0x00,
    0x1D, 0x00, 0x3A, 0x00,
    0x00, 0x00, 0x00, 0x00
)

function Test-BytesEqual {
    param($A, $B)

    if ($A -isnot [byte[]] -or $B -isnot [byte[]]) {
        return $false
    }
    if ($A.Length -ne $B.Length) {
        return $false
    }
    for ($i = 0; $i -lt $A.Length; $i++) {
        if ($A[$i] -ne $B[$i]) {
            return $false
        }
    }
    return $true
}

function Test-SameContent {
    param(
        [Parameter(Mandatory = $true)]
        [string]$PathA,
        [Parameter(Mandatory = $true)]
        [string]$PathB
    )

    try {
        $bytesA = [System.IO.File]::ReadAllBytes($PathA)
        $bytesB = [System.IO.File]::ReadAllBytes($PathB)
    }
    catch {
        # Missing file, directory, unreadable link, etc.
        return $false
    }

    return (Test-BytesEqual -A $bytesA -B $bytesB)
}

function Test-EntryExists {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    try {
        [void][System.IO.File]::GetAttributes($Path)
        return $true
    }
    catch {
        return $false
    }
}

function Test-IsAdministrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Ensure-Directory {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Get-ScancodeMapValue {
    $key = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($KeyboardLayoutKey, $false)
    if ($null -eq $key) {
        return $null
    }
    try {
        $value = $key.GetValue('Scancode Map', $null)
        if ($null -eq $value) {
            return $null
        }
        if ($value -isnot [byte[]]) {
            throw "Existing 'Scancode Map' registry value is not REG_BINARY; refusing to overwrite it."
        }
        # Leading comma keeps PowerShell from unrolling the byte array.
        return ,$value
    }
    finally {
        $key.Close()
    }
}

function Set-ScancodeMapValue {
    param(
        [Parameter(Mandatory = $true)]
        [byte[]]$Bytes
    )

    $key = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($KeyboardLayoutKey, $true)
    if ($null -eq $key) {
        $key = [Microsoft.Win32.Registry]::LocalMachine.CreateSubKey($KeyboardLayoutKey)
    }
    if ($null -eq $key) {
        throw "Could not open registry key: HKLM\$KeyboardLayoutKey"
    }
    try {
        $key.SetValue('Scancode Map', $Bytes, [Microsoft.Win32.RegistryValueKind]::Binary)
    }
    finally {
        $key.Close()
    }
}

# Validate every source up front so a broken checkout fails before any changes.
foreach ($entry in $FileMap) {
    $source = Join-Path -Path $DotfilesDir -ChildPath $entry.Source
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing dotfile source: $source"
    }
}

# Check the keyboard remap state early so an elevation problem fails before any changes.
$keyboardRemapRequested = -not $SkipKeyboardRemap
$existingScancodeMap = $null
$keyboardRemapNeedsUpdate = $false

if ($keyboardRemapRequested) {
    $existingScancodeMap = Get-ScancodeMapValue
    $keyboardRemapNeedsUpdate = -not (Test-BytesEqual -A $existingScancodeMap -B $CapsCtrlScancodeMap)

    if ($keyboardRemapNeedsUpdate -and -not $DryRun -and -not (Test-IsAdministrator)) {
        throw 'Swapping Caps Lock and Left Ctrl writes to HKLM and requires an elevated PowerShell. Re-run as Administrator, or pass -SkipKeyboardRemap.'
    }
}

# Pick an unused backup directory name. Nothing is created until a backup is needed.
$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$backupDir = Join-Path -Path $BackupRoot -ChildPath $timestamp
$suffix = 1
while (Test-Path -LiteralPath $backupDir) {
    $backupDir = Join-Path -Path $BackupRoot -ChildPath ('{0}-{1}' -f $timestamp, $suffix)
    $suffix++
}

$backedUpAny = $false

foreach ($entry in $FileMap) {
    $source = Join-Path -Path $DotfilesDir -ChildPath $entry.Source
    $target = $entry.Target
    $displayTarget = '~\' + $target
    $destination = Join-Path -Path $HomeDir -ChildPath $target

    $destinationExists = Test-EntryExists -Path $destination

    if ($destinationExists -and (Test-SameContent -PathA $source -PathB $destination)) {
        Write-Host ("unchanged  {0}" -f $displayTarget)
        continue
    }

    if ($DryRun) {
        if ($destinationExists) {
            $backupDestination = Join-Path -Path $backupDir -ChildPath $target
            Write-Host ("would back up  {0}  (to {1})" -f $displayTarget, $backupDestination)
        }
        Write-Host ("would install  {0}" -f $displayTarget)
        continue
    }

    if ($destinationExists) {
        $backupDestination = Join-Path -Path $backupDir -ChildPath $target
        $backupParent = Split-Path -Path $backupDestination -Parent
        Ensure-Directory -Path $backupParent
        Move-Item -LiteralPath $destination -Destination $backupDestination -Force
        $backedUpAny = $true
        Write-Host ("backed up  {0}" -f $displayTarget)
    }

    $destinationParent = Split-Path -Path $destination -Parent
    Ensure-Directory -Path $destinationParent

    Copy-Item -LiteralPath $source -Destination $destination -Force
    Write-Host ("installed  {0}" -f $displayTarget)
}

if (-not $keyboardRemapRequested) {
    Write-Host 'skipped    Caps Lock <-> Left Ctrl remap (-SkipKeyboardRemap)'
}
elseif (-not $keyboardRemapNeedsUpdate) {
    Write-Host 'unchanged  Caps Lock <-> Left Ctrl remap'
}
elseif ($DryRun) {
    if ($null -ne $existingScancodeMap) {
        $registryBackup = Join-Path -Path $backupDir -ChildPath 'ScancodeMap.bin'
        Write-Host ("would back up  existing Scancode Map  (to {0})" -f $registryBackup)
    }
    Write-Host 'would install  Caps Lock <-> Left Ctrl remap  (HKLM registry; log off or restart to apply)'
}
else {
    if ($null -ne $existingScancodeMap) {
        Ensure-Directory -Path $backupDir
        $registryBackup = Join-Path -Path $backupDir -ChildPath 'ScancodeMap.bin'
        [System.IO.File]::WriteAllBytes($registryBackup, $existingScancodeMap)
        $backedUpAny = $true
        Write-Host ("backed up  existing Scancode Map  (to {0})" -f $registryBackup)
    }
    Set-ScancodeMapValue -Bytes $CapsCtrlScancodeMap
    Write-Host 'installed  Caps Lock <-> Left Ctrl remap  (log off or restart Windows to apply)'
}

if ($backedUpAny) {
    Write-Host ("Backups saved in {0}" -f $backupDir)
}
if ($DryRun) {
    Write-Host 'Dry run complete. No changes were made.'
}
elseif ($keyboardRemapRequested -and $keyboardRemapNeedsUpdate) {
    Write-Host 'Done. Restart Vim or Emacs to pick up the new configuration, and log off or restart Windows to activate the Caps Lock/Ctrl swap.'
}
else {
    Write-Host 'Done. Restart Vim or Emacs to pick up the new configuration.'
}
