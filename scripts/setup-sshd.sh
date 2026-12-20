#!/bin/bash
# install/enable sshd
set -xeuo pipefail
pacman -Q openssh || sudo pacman -S --needed openssh
sudo systemctl enable --now sshd
exit 0
