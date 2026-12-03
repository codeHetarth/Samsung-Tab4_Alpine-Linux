#!/system/bin/sh
# Started by start-moviebox.sh on Android's own shell, outside Alpine.
# MovieBox-TUI writes the stream URL to play.url. This opens it in VLC,
# then MX Player, then the system video app.

FILE=/sdcard/Download/play.url
if [ ! -d /sdcard/Download ]; then
  if [ -d /storage/sdcard0/Download ]; then
    FILE=/storage/sdcard0/Download/play.url
  elif [ -d /mnt/sdcard/Download ]; then
    FILE=/mnt/sdcard/Download/play.url
  fi
fi

AM=/system/bin/am
echo $$ >/sdcard/Download/moviebox-watch.pid
echo "Waiting for $FILE"

open_with() {
  component=$1
  if [ -n "$subtitle" ]; then
    "$AM" start --user 0 -n "$component" -a android.intent.action.VIEW \
      -d "$url" -t "video/*" -e subtitles_location "$subtitle"
  else
    "$AM" start --user 0 -n "$component" -a android.intent.action.VIEW \
      -d "$url" -t "video/*"
  fi
}

while true; do
  if [ -f "$FILE" ]; then
    url=""
    subtitle=""
    while IFS= read -r line; do
      case "$line" in
        subtitle=*) subtitle=${line#subtitle=} ;;
        "") ;;
        *)
          if [ -z "$url" ]; then
            url=$line
          fi
          ;;
      esac
    done < "$FILE"
    if [ -n "$url" ]; then
      echo "Opening $url"
      opened=0
      # Android 4.4 rejects am start unless --user 0 is set. VLC 3.7
      # receives VIEW intents on StartActivity.
      for component in \
        org.videolan.vlc/.StartActivity \
        org.videolan.vlc/org.videolan.vlc.gui.video.VideoPlayerActivity \
        com.mxtech.videoplayer.ad/com.mxtech.videoplayer.ActivityScreen \
        com.mxtech.videoplayer.pro/com.mxtech.videoplayer.ActivityScreen
      do
        out=$(open_with "$component" 2>&1)
        code=$?
        echo "$out"
        case "$out" in
          *Error*|*does\ not\ exist*|*Activity\ not\ started*|*Permission\ Denial*) continue ;;
        esac
        if [ "$code" -eq 0 ]; then
          opened=1
          break
        fi
      done
      if [ "$opened" -eq 0 ]; then
        if [ -n "$subtitle" ]; then
          out=$("$AM" start --user 0 -a android.intent.action.VIEW -d "$url" -t "video/*" -e subtitles_location "$subtitle" 2>&1)
        else
          out=$("$AM" start --user 0 -a android.intent.action.VIEW -d "$url" -t "video/*" 2>&1)
        fi
        code=$?
        echo "$out"
        case "$out" in
          *Error*|*does\ not\ exist*|*Activity\ not\ started*|*Permission\ Denial*) ;;
          *)
            if [ "$code" -eq 0 ]; then
              opened=1
            fi
            ;;
        esac
      fi
      rm -f "$FILE"
    else
      rm -f "$FILE"
    fi
  fi
  sleep 1
done
