#!/system/bin/sh
# Enter the Alpine armhf rootfs. Extra arguments are passed to /bin/sh.
ROOT=/data/local/tmp/alpine
export PROOT_TMP_DIR=$ROOT/tmp
export PROOT_NO_SECCOMP=1
mkdir -p "$PROOT_TMP_DIR"
cd "$ROOT"
exec "$ROOT/proot" -r "$ROOT/rootfs" -w /root \
  -b /dev \
  -b /proc \
  -b /sys \
  -b /data/local/tmp \
  /bin/sh "$@"
