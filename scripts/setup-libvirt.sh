#!/bin/bash
# install/enable libvirt
set -xeuo pipefail
sudo pacman -S --needed qemu-desktop virt-manager libvirt dnsmasq
# setup monolithic services: https://libvirt.org/daemons.html#monolithic-systemd-integration
sudo systemctl enable --now libvirtd.service libvirtd.socket libvirtd-ro.socket libvirtd-admin.socket
sudo usermod -G libvirt -a `id -un`
# connect to system socket as default
f=$HOME/.config/libvirt/libvirt.conf
mkdir -p $(dirname $f)
cat <<EOF > $f
# connect to system-wide libvirt (default is user's session)
# see https://listman.redhat.com/archives/libvirt-users/2018-October/msg00067.html
uri_default = "qemu:///system"
EOF
cat <<EOF
Relogin (to be member of "libvirt" group) and
run:
virsh net-autostart default
virsh net-start default
EOF
exit 0
