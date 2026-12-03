#!/system/bin/sh
ROOT=/data/local/tmp/alpine
cd "$ROOT" || exit 1
chmod 755 proot busybox start.sh
mkdir -p tmp rootfs

echo "=== busybox ==="
./busybox uname -a || exit 1

if [ ! -f rootfs/etc/alpine-release ]; then
  echo "=== extract ==="
  ./busybox tar -xzf alpine-minirootfs-3.16.9-armhf.tar.gz -C rootfs || exit 1
fi

./busybox printf '%s\n' 'nameserver 1.1.1.1' 'nameserver 8.8.8.8' > rootfs/etc/resolv.conf

echo "=== proot ==="
export PROOT_TMP_DIR=$ROOT/tmp
export PROOT_NO_SECCOMP=1
./proot -r "$ROOT/rootfs" -w / \
  -b /dev -b /proc -b /sys \
  /bin/cat /etc/alpine-release || exit 1
echo ALPINE_OK
