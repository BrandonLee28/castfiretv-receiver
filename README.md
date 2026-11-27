# CastFireTV

Mirror your Mac from Control Center to an Android-based Fire TV. The current release uses the original, developer-signed AirPlay Server 0.0.36 APK tested on a Fire TV Stick 4K (2nd generation).

## Install from your Mac

1. Install [Android Platform Tools](https://developer.android.com/tools/releases/platform-tools). With Homebrew, run `brew install --cask android-platform-tools`. Then clone this repository.
2. On the Fire TV, enable **ADB Debugging** in **Settings → My Fire TV → Developer Options**. If Developer Options is hidden, select the device name seven times under **My Fire TV → About**. Find the IP address under **About → Network**.
3. From the cloned repository, run this command with your Fire TV's IP address and approve its debugging prompt. Run the command again if the prompt was still pending when it exited.

   ```sh
   ./install.sh 192.0.2.10
   ```

Connect both devices to the same local network. Select **Control Center → Screen Mirroring → Android AirPlay** on your Mac. The [GitHub release](https://github.com/BrandonLee28/castfiretv-receiver/releases/tag/upstream-v0.0.36) also has the APK for manual sideloading.

The APK requires Fire OS based on Android 6 or newer. Amazon's [Fire TV model list](https://developer.amazon.com/docs/device-specs/identify-fire-tv-devices) identifies the operating system for each model. Vega OS uses its own app format.

## Source

The original receiver is [AirPlay Server by jqssun](https://github.com/jqssun/android-airplay-server/tree/v0.0.36), licensed under GPL-3.0-only. The release includes the [corresponding F-Droid source archive](https://f-droid.org/repo/io.github.jqssun.airplay_36_src.tar.gz).

## CastFireTV preview

CastFireTV is a GPL-3.0-only modification of AirPlay Server v0.0.36. The November 26, 2026 changes add a TV home screen, a TV color theme, and the CastFireTV app and receiver names. The pinned native dependencies are recorded as Git submodules. Clone with `git clone --recurse-submodules https://github.com/BrandonLee28/castfiretv-receiver.git` to obtain the build source. It appears as **CastFireTV** in the Fire TV app list and in your Mac’s Screen Mirroring menu. The TV home screen shows the receiver status and name, with Settings focused for the remote.

The [build workflow](.github/workflows/build-android.yml) produces an installable preview APK. To try it, force-stop **AirPlay Server** in Fire TV’s **Settings → Applications → Manage Installed Applications**, download the `castfiretv-preview` artifact from a successful build in the Actions tab, and unzip it. With ADB connected, run:

```sh
adb -s FIRE_TV_IP:5555 install app-debug.apk
adb -s FIRE_TV_IP:5555 shell am start -n io.github.brandonlee28.castfiretv/io.github.jqssun.airplay.MainActivity
```

Use one receiver at a time because both use the same default network port. The original APK remains the default installer until the redesigned receiver is tested on a Fire TV.
