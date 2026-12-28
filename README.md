# dmc-init

Config setup scripts and dotfiles (bash, vim, emacs).

## Install

- `config-setup/setup.sh` — Linux/macOS: installs dotfiles into `$HOME`,
  backing up existing files to `~/.dotfiles-backup/<timestamp>/`.
  Pass `--dry-run` to preview.
- `config-setup/setup.ps1` — Windows: installs the Windows-relevant dotfiles
  (vim, emacs). Pass `-DryRun` to preview.

## MacBook key remap

`config-setup/swap-keys.sh` — for Linux on a MacBook, swaps Option/Command
(kernel `hid_apple` level) and turns Caps Lock into an extra Ctrl (udev hwdb
level), then rebuilds the initramfs and reboots.

Run once after install:

```sh
./config-setup/swap-keys.sh
```
