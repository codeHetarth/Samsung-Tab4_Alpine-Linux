# Samsung Galaxy Tab 4 — Alpine Linux

Alpine Linux 3.24 on a Samsung Galaxy Tab 4 7.0 (SM-T231, Android 4.4.2, Dega3g, 32-bit ARM (`armeabi-v7a`)). Another Term is the terminal that starts it. MovieBox is optional. The computer can be Windows, macOS, or Linux. The tablet steps are the same for all three.

Play video at **720p H.264**, with VLC hardware acceleration **disabled**.

## 1. Install Alpine from the computer

Plug in the tablet and turn on USB debugging. Install [Android platform-tools](https://developer.android.com/tools/releases/platform-tools) so the `adb` command exists. Open a terminal in this repository.

macOS and Linux:

```sh
cd rootfs/anotherterm
./install.sh
```

Windows, in PowerShell or Command Prompt. This needs [Git Bash](https://git-scm.com/downloads) so `bash` exists:

```bat
cd rootfs\anotherterm
bash install.sh
```

That installs Another Term and copies Alpine to the tablet. Details: [rootfs/anotherterm](rootfs/anotherterm/README.md).

## 2. Open Alpine on the tablet

In Another Term, create one favorite. Set **Execute** to only this line:

```sh
sh /sdcard/Download/alpine-kit/setup-alpine.sh
```

Tap the favorite. The first tap installs Alpine. Later taps only open the shell. The prompt is `#`.

## 3. Optional: MovieBox

From the computer, with the tablet plugged in.

macOS and Linux:

```sh
cd MovieBox-Tui/tab4
./install.sh
```

Windows:

```bat
cd MovieBox-Tui\tab4
bash install.sh
```

That installs VLC and the play scripts. Details: [MovieBox-Tui/tab4](MovieBox-Tui/tab4/README.md).

Then open the Alpine favorite once and run:

```sh
cp /sdcard/Download/moviebox/moviebox-tui /usr/local/bin/moviebox-tui
chmod 755 /usr/local/bin/moviebox-tui
```

Create a second Another Term favorite. Set **Execute** to only this line:

```sh
sh /sdcard/Download/moviebox/start-moviebox.sh
```

Tap that favorite when you want MovieBox. It starts Alpine, MovieBox, and the VLC watcher. Leave the Alpine favorite closed.

## Credits

[Another Term](https://github.com/green-green-avk/AnotherTerm) is the terminal. [Alpine Linux](https://alpinelinux.org/) is the system. [VLC](https://www.videolan.org/) 3.7.2 `armeabi-v7a` in this repository is VideoLAN's unmodified build; [source](https://code.videolan.org/videolan/vlc-android/-/tags/3.7.2).

MovieBox-TUI in `MovieBox-Tui/` comes from [mesamirh/MovieBox-Tui](https://github.com/mesamirh/MovieBox-Tui) 0.1.30, under MIT OR Apache-2.0. The license files are [LICENSE-MIT](MovieBox-Tui/LICENSE-MIT) and [LICENSE-APACHE](MovieBox-Tui/LICENSE-APACHE). This repository adds the Tab 4 kit and the playback change that hands the stream to VLC.
