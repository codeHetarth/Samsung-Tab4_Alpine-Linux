#!/bin/bash
# Install VLC and copy the MovieBox play watcher onto the SM-T231.
# Alpine in Another Term is a separate kit. This only adds playback.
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

echo "=== install VLC ==="
adb install -r VLC-Android-3.7.2-armeabi-v7a.apk

echo "=== copy play watcher ==="
adb shell 'mkdir -p /sdcard/Download/moviebox'
adb push watch-play.sh /sdcard/Download/moviebox/watch-play.sh
adb push start-moviebox.sh /sdcard/Download/moviebox/start-moviebox.sh
if [ -f moviebox-tui ]; then
  adb push moviebox-tui /sdcard/Download/moviebox/moviebox-tui
fi

echo
echo "VLC is installed. MovieBox starts from one Another Term favorite."
echo "In VLC: Settings, Video, Hardware acceleration, Disabled. Play 720p H.264."
echo "Inside Alpine, if moviebox-tui was copied:"
echo "  cp /sdcard/Download/moviebox/moviebox-tui /usr/local/bin/moviebox-tui"
echo "  chmod 755 /usr/local/bin/moviebox-tui"
echo "Set the favorite Execute field once:"
echo "  sh /sdcard/Download/moviebox/start-moviebox.sh"
