# unchained-packer-template

Parallels boxes for Apple silicon (aarch64). The templates build FreeBSD 14,
FreeBSD 15.2-RELEASE with pkgbase, AlmaLinux 9.9, AlmaLinux 10.3 and
Debian 13.8.

## Start a published box

Install Parallels Desktop, Vagrant and the `vagrant-parallels` plugin.
Create a directory for one VM.

```sh
mkdir vagrant-virtualmachine
cd vagrant-virtualmachine
```

Run **one** of the following commands. These examples use version `26.12.15`.

### AlmaLinux 9

```sh
vagrant init UNCHAINED-AlmaLinux-9-aarch64-26.12.15 https://www.unchained.co.jp/pub/boxes/UNCHAINED-AlmaLinux-9-aarch64-26.12.15-parallels.box
```

### AlmaLinux 10

```sh
vagrant init UNCHAINED-AlmaLinux-10-aarch64-26.12.15 https://www.unchained.co.jp/pub/boxes/UNCHAINED-AlmaLinux-10-aarch64-26.12.15-parallels.box
```

### Debian 13

```sh
vagrant init UNCHAINED-Debian-13-aarch64-26.12.15 https://www.unchained.co.jp/pub/boxes/UNCHAINED-Debian-13-aarch64-26.12.15-parallels.box
```

### FreeBSD 14

```sh
vagrant init UNCHAINED-FreeBSD-14-aarch64-26.12.15 https://www.unchained.co.jp/pub/boxes/UNCHAINED-FreeBSD-14-aarch64-26.12.15-parallels.box
```

### FreeBSD 15

```sh
vagrant init UNCHAINED-FreeBSD-15-aarch64-26.12.15 https://www.unchained.co.jp/pub/boxes/UNCHAINED-FreeBSD-15-aarch64-26.12.15-parallels.box
```

### Start and connect

```sh
vagrant up --provider=parallels
vagrant ssh
```

Vagrant downloads the box on first use. Direct URLs do not support
`vagrant box update`. To try a newer release, use a fresh directory and
change the date in both the box name and the URL.

## Build locally

Install Packer and Parallels Desktop. To start the box, also install
Vagrant and the `vagrant-parallels` plugin.

| Guest OS | `TARGET` |
| --- | --- |
| AlmaLinux 9 | `almalinux9-aarch64` |
| AlmaLinux 10 | `almalinux10-aarch64` |
| Debian 13 | `debian13-aarch64` |
| FreeBSD 14 | `freebsd14-aarch64` |
| FreeBSD 15 | `freebsd15-aarch64` |

From the repository root, set `TARGET` to a directory from the table.
Only `TARGET` changes between operating systems. For repeat builds, choose
a new `VERSION` and move any previous `output-*` directory out of the
target directory before running Packer.

```sh
TARGET=almalinux10-aarch64
export VERSION=26.12.15
cd "$TARGET"
packer init .
packer validate .
packer build .
```

### Start the local box

In the same shell, register the generated box and start a VM in a new
directory.

```sh
BOX="${TARGET}-${VERSION}-local"
vagrant box add "$BOX" ./UNCHAINED-*-"$VERSION"-parallels.box
cd "$(mktemp -d)"
vagrant init "$BOX"
vagrant up --provider=parallels
vagrant ssh
```
