#!/system/bin/sh
# One Another Term favorite. Starts the VLC watcher, then MovieBox inside Alpine.
# Execute:
#   sh /sdcard/Download/moviebox/start-moviebox.sh

KIT=/sdcard/Download/alpine-kit
if [ ! -f "$KIT/setup-alpine.sh" ]; then
  KIT=/storage/sdcard0/Download/alpine-kit
fi
if [ ! -f "$KIT/setup-alpine.sh" ]; then
  echo "Alpine is not installed. Set up Alpine first."
  exit 1
fi

WATCH=/sdcard/Download/moviebox/watch-play.sh
if [ ! -f "$WATCH" ]; then
  WATCH=$KIT/watch-play.sh
fi
if [ ! -f "$WATCH" ]; then
  echo "Cannot find watch-play.sh"
  exit 1
fi

BASE="${DATA_DIR:-$HOME}"
if [ ! -f "$BASE/alpine/usr/local/bin/moviebox-tui" ]; then
  echo "moviebox-tui is not installed inside Alpine yet."
  exit 1
fi

if [ -f /sdcard/Download/moviebox-watch.pid ]; then
  kill "$(cat /sdcard/Download/moviebox-watch.pid)" 2>/dev/null
  rm -f /sdcard/Download/moviebox-watch.pid
fi

sh "$WATCH" >/sdcard/Download/moviebox-watch.log 2>&1 &
exec sh "$KIT/setup-alpine.sh" /usr/local/bin/moviebox-tui
