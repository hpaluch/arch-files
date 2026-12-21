#!/bin/bash
# install/enable sshd
set -xeuo pipefail
sudo pacman -S --needed pulseaudio pulseaudio-alsa alsa-utils
systemctl --user enable --now pulseaudio.socket pulseaudio.service pulseaudio-x11.service
pactl info
exit 0
