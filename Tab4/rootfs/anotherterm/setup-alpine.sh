#!/system/bin/sh
# Run this from an Another Term local terminal:
#   sh /sdcard/Download/alpine-kit/setup-alpine.sh
BASE="${DATA_DIR:-$HOME}"
SRC=/sdcard/Download/alpine-kit
if [ ! -f "$SRC/busybox" ]; then
  SRC=/storage/sdcard0/Download/alpine-kit
fi
if [ ! -f "$SRC/busybox" ]; then
  echo "Cannot find busybox under Download/alpine-kit"
  exit 1
fi

BB="$BASE/busybox"
cp "$SRC/busybox" "$BB"
chmod 755 "$BB"

"$BB" mkdir -p "$BASE/root/bin" "$BASE/root/libexec/proot" "$BASE/alpine" "$BASE/tmp"
"$BB" cp "$SRC/root/bin/proot" "$BASE/root/bin/proot"
"$BB" cp "$SRC/root/bin/proot-userland" "$BASE/root/bin/proot-userland"
"$BB" cp "$SRC/root/libexec/proot/loader" "$BASE/root/libexec/proot/loader"
"$BB" chmod 755 \
  "$BASE/root/bin/proot" \
  "$BASE/root/bin/proot-userland" \
  "$BASE/root/libexec/proot/loader"

if [ ! -f "$BASE/alpine/etc/alpine-release" ]; then
  echo "Extracting Alpine..."
  if ! "$BB" tar -xzf "$SRC/alpine-minirootfs.tar.gz" -C "$BASE/alpine"; then
    echo "Alpine extract failed."
    exit 1
  fi
  if [ ! -f "$BASE/alpine/etc/alpine-release" ]; then
    echo "Alpine extract did not produce a system."
    exit 1
  fi
fi

"$BB" printf '%s\n' 'nameserver 8.8.8.8' 'nameserver 1.1.1.1' > "$BASE/alpine/etc/resolv.conf"
"$BB" printf '%s\n' \
  'http://dl-cdn.alpinelinux.org/alpine/v3.24/main' \
  'http://dl-cdn.alpinelinux.org/alpine/v3.24/community' \
  > "$BASE/alpine/etc/apk/repositories"

export PROOT_TMP_DIR="$BASE/tmp"
export PROOT_LOADER="$BASE/root/libexec/proot/loader"
BINDS="-b /dev -b /proc -b /sys"
for mount in /sdcard /storage /mnt/sdcard; do
  if [ -d "$mount" ]; then
    BINDS="$BINDS -b $mount"
  fi
done
if [ $# -eq 0 ]; then
  echo "Alpine is ready. Shared storage is visible inside Alpine."
  echo "The next line is the Alpine shell."
  set -- /bin/sh -l
else
  echo "Alpine is ready."
fi
# BINDS is a list of -b arguments and must stay unquoted.
exec "$BASE/root/bin/proot" -0 -r "$BASE/alpine" \
  $BINDS -w /root "$@"
