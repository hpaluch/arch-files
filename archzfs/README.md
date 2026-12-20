# Arch Linux ISO with ZFS support

Here are scripts to generate Arch Linux ISO with ZFS support (including
utilities and kernel modules).

This folder contains modified ISO template from
`/usr/share/archiso/configs/releng` that was customized based on:

- https://wiki.archlinux.org/title/Archiso#ArchZFS_example
- https://wiki.archlinux.org/title/Install_Arch_Linux_on_ZFS#Create_a_custom_ISO

How to build ZFS ISO:

> WARNING: `setup.sh` script below will import and accept foreign PGP key
> from ArchZFS project on: https://github.com/archzfs/archzfs/releases/tag/experimental

- first prepare your system with:
  ```shell
  ./setup.sh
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

