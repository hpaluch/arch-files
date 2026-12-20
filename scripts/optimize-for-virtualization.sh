#!/bin/bash
# optimize Arch for virtualization
set -xeuo pipefail
pkgs="virt-what"
pacman -Q $pkgs || sudo pacman -S --needed $pkgs
vv=$( sudo virt-what || true )

[ -z "$vv" ] || {

echo "VM detected"
fw_pkgs=$( pacman -Qqs 'linux-firmware' || true )
[ -z "$fw_pkgs" ] || sudo pacman -R $fw_pkgs
# install qemu-guest-agent
[ "$vv" != "kvm" ] || sudo pacman -S --needed qemu-guest-agent
# TODO: vmware, virtualbox, ...

}
exit 0
