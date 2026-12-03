# Samsung Galaxy Tab 4 — Alpine Linux

Alpine Linux 3.24 on a Samsung Galaxy Tab 4 7.0 (SM-T231) running Android 4.4.2.

Another Term is the terminal. Its PRoot build from before Android 5 starts Alpine inside the tablet, with current `apk` packages and a normal shell. The Android screen stays as it is. MovieBox is optional, for people who also want video.

The project files are in [Tab4](Tab4/). That folder holds the Alpine kit, the MovieBox source, VLC, and the scripts. The factory firmware archive and the Rust compiler cache stay on the computer. GitHub cannot accept those files, and neither one is needed to install Alpine or MovieBox.

## Two parts

**Alpine.** A shell and `apk` on the tablet.

[Open the Alpine kit](Tab4/rootfs/anotherterm/README.md)

Plug in the tablet, run `./install.sh` from that folder, and save one Another Term favorite. Tapping it opens Alpine. The first tap installs the system. Later taps only open the shell.

**MovieBox.** Search for a film in Alpine and play it in VLC.

[Open the MovieBox kit](Tab4/MovieBox-Tui/tab4/README.md)

Install Alpine first. MovieBox adds VLC and a second favorite. Tapping that favorite opens MovieBox, with the player watcher already running.

## This tablet

| | |
| --- | --- |
| Model | SM-T231, Galaxy Tab 4 7.0 3G |
| System | Android 4.4.2, 32-bit ARM (`armeabi-v7a`) |
| Alpine | 3.24.4, armv7, started from Another Term |
| Video | VLC 3.7.2 `armeabi-v7a`, 720p H.264, hardware acceleration disabled |

## Credits

MovieBox-TUI is not this project's work. The program in `Tab4/MovieBox-Tui/` is taken from [mesamirh/MovieBox-Tui](https://github.com/mesamirh/MovieBox-Tui), version 0.1.30. It stays under its own license, MIT OR Apache-2.0. Those license files are [MovieBox-Tui/LICENSE-MIT](Tab4/MovieBox-Tui/LICENSE-MIT) and [MovieBox-Tui/LICENSE-APACHE](Tab4/MovieBox-Tui/LICENSE-APACHE), and the copyright notice in them stays with the original authors. This repository adds the Tab 4 Alpine kit and the small playback change that writes a stream address for VLC.

[Another Term](https://github.com/green-green-avk/AnotherTerm) provides the terminal and the old PRoot. [Alpine Linux](https://alpinelinux.org/) is the system inside it. [VLC](https://www.videolan.org/) plays the video. The VLC package in this repository is VideoLAN's unmodified 3.7.2 build. Its source is at https://code.videolan.org/videolan/vlc-android/-/tags/3.7.2.
