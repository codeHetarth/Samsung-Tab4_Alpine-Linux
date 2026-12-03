# MovieBox on the Galaxy Tab 4

Playback files for MovieBox-TUI on a Samsung Galaxy Tab 4 7.0 (SM-T231, Android 4.4.2). Alpine itself is a separate kit. This directory is only for people who want MovieBox to play video.

MovieBox-TUI searches for a stream. It does not play video. On a normal Android phone it hands the stream to Termux, which this tablet cannot run. The change in `src/player.rs` (one directory up from here) writes the stream address to `/sdcard/Download/play.url`. VLC opens that address.

## What is here

- VLC for Android 3.7.2, the `armeabi-v7a` build, unmodified
- `watch-play.sh`, which opens the stream in VLC
- `start-moviebox.sh`, which starts that watcher and then MovieBox
- `install.sh`, which installs VLC and copies these scripts over USB

The VLC file is VideoLAN's own package. Source for that release:

https://code.videolan.org/videolan/vlc-android/-/tags/3.7.2

## Install once

Install the Tab 4 Alpine kit first and open its shell once, so Alpine exists on the tablet. Alpine does not need to be running for the next command.

Plug in the tablet. macOS and Linux, from this directory:

```sh
./install.sh
```

Windows, from this directory. This needs [Git Bash](https://git-scm.com/downloads):

```bat
bash install.sh
```

That installs VLC and copies the scripts to `/sdcard/Download/moviebox/`.

In VLC: **Settings → Video → Hardware acceleration → Disabled**. This chip plays 720p H.264 that way. 1080p, 4K, and x265 drop the picture and keep the sound.

Build the binary on a computer. The tablet cannot compile it. The target is `armv7-unknown-linux-musleabihf`. `ring` needs a C compiler for that target. When Zig is the linker, Rust also needs `-C link-self-contained=no`, or the link fails with two copies of `_start`.

```sh
cargo build --release --target armv7-unknown-linux-musleabihf
```

Copy `target/armv7-unknown-linux-musleabihf/release/moviebox-tui` into this directory and run `./install.sh` again. Then open the Alpine shell and run:

```sh
cp /sdcard/Download/moviebox/moviebox-tui /usr/local/bin/moviebox-tui
chmod 755 /usr/local/bin/moviebox-tui
```

The binary will not run from `/sdcard`. Close the Alpine shell after the copy.

In Another Term, create a second favorite. Set its **Execute** field once to:

```sh
sh /sdcard/Download/moviebox/start-moviebox.sh
```

## Every later start

Open Another Term and tap the MovieBox favorite. It starts the VLC watcher and opens MovieBox inside Alpine. You do not also open the Alpine favorite, and you do not type the Alpine setup line.

Choose a **720p** file and press play. Streams that need a Referer or User-Agent are opened through MovieBox's local proxy, which Android can reach at `127.0.0.1`. A subtitle file is copied to `/sdcard/Download` and passed to VLC. Calling `am` from inside Alpine fails on this tablet, because PRoot and Android's linker disagree, and Android 4.4 rejects `am start` unless `--user 0` is set. VLC 3.7 receives the stream on `org.videolan.vlc/.StartActivity`.

`start-moviebox.sh` depends on the Alpine kit's `setup-alpine.sh` accepting a program name. That is the script in the Tab 4 Alpine kit.
