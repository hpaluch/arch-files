# Arch Linux ISO with ZFS support

Here are scripts to generate Arch Linux ISO with ZFS support (including
utilities and kernel modules).

This folder contains modified ISO template from
`/usr/share/archiso/configs/releng` that was customized based on:

- https://wiki.archlinux.org/title/Archiso#ArchZFS_example
- https://wiki.archlinux.org/title/Install_Arch_Linux_on_ZFS#Create_a_custom_ISO

How to build ZFS ISO:

- first prepare your system:
  ```shell
  sudo pacman -S --needed archiso
  # import keys for external ZFS repository
  sudo pacman-key --recv-keys 3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
  pacman-key --finger 3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
  sudo pacman-key --lsign-key 3A9917BF0DED5C13F69AC68FABEC0A1208037BE9
  ```
- and then run:  
  ```shell
  ./build-iso.sh
  ```

# Tips

To quickly see what files were changed from `/usr/share/archiso/configs/releng`
template, try this command:

```shell
diff --no-dereference -qru /usr/share/archiso/configs/releng .
```

