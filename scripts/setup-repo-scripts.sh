#!/bin/bash
# install 
set -euo pipefail
sd=
[ `id -u` -eq 0 ] || sd="sudo "
pacman -Q git || ${sd}pacman -S --needed git

# clone my repos that contains scripts to be installed
for i in hpaluch-pil/linux-scripts hpaluch-pil/pil-git-scripts
do
	td=~/projects/github.com/$i
	bd=$(dirname $td)
	[ -d "$td" ] || {
		mkdir -vp $bd
		git clone -C $bd https://github.com/$i
	}
done
[ -x /usr/local/bin/push_branch.sh ] || ${sd}cp -v ~/projects/github.com/hpaluch-pil/pil-git-scripts/scripts/*.sh /usr/local/bin
[ -x /usr/local/bin/cz_to_ascii.sh ] || ${sd}cp -v ~/projects/github.com/hpaluch-pil/linux-scripts/{git,non-ascii}/*.sh /usr/local/bin

if grep -q '\bbtrfs\b' /proc/mounts; then
	[ -x /usr/local/sbin/btrfs-balance.sh ] || ${sd}cp -v ~/projects/github.com/hpaluch-pil/linux-scripts/btrfs/*.sh /usr/local/sbin
fi
exit 0
