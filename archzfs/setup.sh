#!/bin/bash
set -xeuo pipefail
sudo pacman -S --needed archiso
# import keys for external ZFS repository
sudo pacman-key --recv-keys 3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
sudo pacman-key --finger 3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
sudo pacman-key --lsign-key 3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
exit 0
