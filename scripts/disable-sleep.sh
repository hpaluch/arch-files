#!/bin/bash
# disable sleep in systemd - simply by changing all lines with =yes to =no
set -xeuo pipefail
sudo sed -i '/=yes$/s/^#\(.*=\).*/\1no/' /etc/systemd/sleep.conf
exit 0
