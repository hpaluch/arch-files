#!/bin/bash
# setup ZFS using ArchZFS repo
set -xeuo pipefail

f=/usr/share/pacman/keyrings/archzfs-trusted
[ -f "$f" ] || echo '3A9917BF0DED5C13F69AC68FABEC0A1208037BE9:4:' | sudo tee $f

# add repo now
f=/etc/pacman.d/archzfs_mirrorlist
[ -f "$f" ] || echo 'Server = https://github.com/archzfs/archzfs/releases/download/experimental' | sudo tee $f
f=/etc/pacman.conf
grep '^\[archzfs\]' $f || echo -e '[archzfs]\nInclude = /etc/pacman.d/archzfs_mirrorlist' | sudo tee -a $f

zk=3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
# import ArchZFS key
sudo pacman-key --finger $zk || {
       	sudo pacman-key --recv-keys $zk
	sudo pacman-key --lsign-key $zk
	sudo pacman-key --finger $zk
}


# update system and install required ZFS packages
sudo pacman -Sy --needed archlinux-keyring
sudo pacman -Syu
sudo pacman -S --needed zfs-utils zfs-dkms linux-headers linux-lts-headers
set +x
echo "now reboot and try: modprobe zfs && zpool list"
exit 0
