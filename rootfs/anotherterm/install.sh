#!/bin/bash
# Install Another Term and copy the Alpine kit onto the SM-T231.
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
adb shell 'getprop ro.product.model; getprop ro.build.version.release; getprop ro.product.cpu.abi'

echo "=== install Another Term ==="
adb install -r app-redist-versioned-release.apk

echo "=== copy Alpine kit ==="
adb shell 'mkdir -p /sdcard/Download/alpine-kit/root/bin /sdcard/Download/alpine-kit/root/libexec/proot'
adb push kit/busybox /sdcard/Download/alpine-kit/busybox
adb push kit/root/bin/proot /sdcard/Download/alpine-kit/root/bin/proot
adb push kit/root/bin/proot-userland /sdcard/Download/alpine-kit/root/bin/proot-userland
adb push kit/root/libexec/proot/loader /sdcard/Download/alpine-kit/root/libexec/proot/loader
adb push kit/alpine-minirootfs.tar.gz /sdcard/Download/alpine-kit/alpine-minirootfs.tar.gz
adb push setup-alpine.sh /sdcard/Download/alpine-kit/setup-alpine.sh

echo
echo "Another Term is installed and the Alpine files are in Download/alpine-kit."
echo "On the tablet, save one Another Term favorite. Its Execute field is:"
echo "  sh /sdcard/Download/alpine-kit/setup-alpine.sh"
echo "Tap that favorite. At the # prompt, run: apk update"
