# Samsung Galaxy Tab 4 — Alpine Linux

Alpine Linux on a Samsung Galaxy Tab 4 7.0 (SM-T231, Android 4.4.2, Dega3g, 32-bit ARM (`armeabi-v7a`)), started from Another Term.

This directory is the terminal and the PRoot build that still runs on Android 4.4, plus Alpine 3.24.4 for 32-bit ARM. Android 4.4 cannot run Termux. Another Term can, and Alpine inside it has current `apk` packages and modern TLS. The Android screen stays as it is. Alpine is a terminal.

## What is here

- Another Term, and the pre-Android 5 PRoot build it needs on this tablet
- Alpine 3.24.4 armv7 minirootfs
- `setup-alpine.sh`, which extracts Alpine and opens the shell with `/sdcard` visible
- `install.sh`, which installs Another Term and copies the kit over USB with `adb`

## Requirements

- SM-T231 or the same Tab 4 family, Android 4.4, 32-bit ARM
- USB debugging on the computer side

## Start Alpine

Plug in the tablet and turn on USB debugging. macOS and Linux, from this directory:

```sh
./install.sh
```

Windows, from this directory. This needs [Git Bash](https://git-scm.com/downloads):

```bat
bash install.sh
```

That installs Another Term, then copies the kit to `/sdcard/Download/alpine-kit/`. `install.sh` uses the files in `kit/` plus `app-redist-versioned-release.apk`.

On the tablet, open Another Term and create a favorite. Set its **Execute** field once to:

```sh
sh /sdcard/Download/alpine-kit/setup-alpine.sh
```

Tap the checkmark. After that, tap the favorite. The prompt changes to `#`. `apk` is available. Plain HTTP Alpine mirrors are already set, because Android 4.4 cannot complete the HTTPS download Another Term would try on its own.

The first tap extracts Alpine. Later taps only open the shell. Closing Another Term does not remove it. A command after the script name runs inside Alpine instead of the shell, which is how MovieBox starts.

## Credits

[Another Term](https://github.com/green-green-avk/AnotherTerm) provides the terminal and the old PRoot. [Alpine Linux](https://alpinelinux.org/) is the system inside it.
