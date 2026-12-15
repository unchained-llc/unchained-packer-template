set -eu
iso=/home/vagrant/prl-tools-lin-arm.iso
mount -o loop "$iso" /mnt
/mnt/install --install
umount /mnt
rm -f "$iso"

# vagrant-parallels 2.4.6 prepends big_writes, which FUSE 3 rejects.
cat > /usr/local/bin/prl_fsd <<'WRAPPER'
#!/bin/sh
if [ "$2" = -o ] && [ "${3#big_writes,}" != "$3" ]; then
    target=$1
    options=${3#big_writes,}
    shift 3
    exec /usr/bin/prl_fsd "$target" -o "$options" "$@"
fi
exec /usr/bin/prl_fsd "$@"
WRAPPER
chmod 755 /usr/local/bin/prl_fsd
