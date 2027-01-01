# Building my packages for Arch Linux

First Update system:

```shell
sudo pacman -Sy --needed archlinux-keyring # always install new GPG keys first
sudo pacman -Syu                           # now perform upgrade
```

Next install following packages:

```shell
sudo pacman -S --needed devtools namcap
```

Example linting, building,  installing and running installed `clockres`:

```shell
cd clockres
namcap PKGBUILD
pkgctl build
# install
sudo pacman -U `pwd`/clockres-[0-9]*-x86_64.pkg.tar.zst
# run from system:
clockres
```

