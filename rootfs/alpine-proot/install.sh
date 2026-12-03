#!/bin/bash
# Push Alpine 3.16 armhf and start it under PRoot on the connected tablet.
set -euo pipefail
cd "$(dirname "$0")"

adb start-server >/dev/null
if ! adb devices | grep -q $'\tdevice$'; then
  echo "No tablet is connected."
  echo "Plug in the SM-T231, set USB mode to MTP, turn on USB debugging, and accept the prompt."
  adb devices -l
  exit 1
fi

echo "=== tablet ==="
adb shell 'uname -a; echo ---; getprop ro.build.version.release; getprop ro.product.model; getprop ro.product.cpu.abi; echo ---; df /data'

abi=$(adb shell getprop ro.product.cpu.abi | tr -d '\r')
case "$abi" in
  armeabi*) ;;
  *)
    echo "This install is for 32-bit ARM. The tablet reported: $abi"
    exit 1
    ;;
esac

echo "=== push ==="
adb shell 'mkdir -p /data/local/tmp/alpine'
adb push proot /data/local/tmp/alpine/proot
adb push busybox /data/local/tmp/alpine/busybox
adb push start.sh /data/local/tmp/alpine/start.sh
adb push install-device.sh /data/local/tmp/alpine/install-device.sh
adb push alpine-minirootfs-3.16.9-armhf.tar.gz /data/local/tmp/alpine/alpine-minirootfs-3.16.9-armhf.tar.gz
adb shell 'chmod 755 /data/local/tmp/alpine/install-device.sh'
adb shell '/data/local/tmp/alpine/install-device.sh'
