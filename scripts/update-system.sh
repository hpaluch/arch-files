#!/bin/bash
# install Arch Linux updates
set -xeuo pipefail
sudo pacman -Sy --needed archlinux-keyring # always install new GPG keys first
sudo pacman -Syu                           # now perform upgrade
exit 0
