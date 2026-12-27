<#
.SYNOPSIS
    Install dotfiles (Vim and Emacs) on Windows.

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

.PARAMETER DryRun
    Show what would be changed without modifying any files.

.EXAMPLE
    .\setup.ps1

.EXAMPLE
    .\setup.ps1 -DryRun
    Preview which files would be changed.
#>
[CmdletBinding()]
param(
    [switch]$DryRun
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

function Ensure-Directory {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

# Validate every source up front so a broken checkout fails before any changes.
foreach ($entry in $FileMap) {
    $source = Join-Path -Path $DotfilesDir -ChildPath $entry.Source
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing dotfile source: $source"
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

if ($backedUpAny) {
    Write-Host ("Backups saved in {0}" -f $backupDir)
}
if ($DryRun) {
    Write-Host 'Dry run complete. No changes were made.'
}
else {
    Write-Host 'Done. Restart Vim or Emacs to pick up the new configuration.'
}
