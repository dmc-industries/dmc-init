#!/bin/sh
# MacBook key remap:
#   1) Option <-> Command swap (kernel hid_apple level)
#   2) Caps Lock -> extra Ctrl (evdev input layer)
set -e

sudo tee /etc/modprobe.d/hid_apple.conf >/dev/null <<'EOF'
options hid_apple swap_opt_cmd=1
EOF

sudo tee /etc/udev/hwdb.d/90-macbook-keys.hwdb >/dev/null <<'EOF'
# MacBook internal keyboard: Caps Lock becomes an extra Ctrl.
evdev:input:b0003v05ACp027C*
 KEYBOARD_KEY_70039=leftctrl
EOF

sudo systemd-hwdb update
sudo mkinitcpio -P
sudo reboot
