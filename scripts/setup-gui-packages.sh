#!/bin/bash
# install my favorite packages for GUI
set -xeuo pipefail
sudo pacman -S --needed \
	firefox librewolf chromium thunderbird ttf-dejavu \
	terminator geany simple-scan keepass keepassxc \
	audacious pragha audacity vlc mpv drawing libreoffice-still
exit 0
