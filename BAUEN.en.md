# Building Ichr yourself

<p><a href="README.en.md">Back to the README</a> &nbsp;·&nbsp; <a href="BAUEN.md">Deutsch</a> &nbsp;·&nbsp; <b>English</b></p>

## Linux

1. Install Blood 0.0.26. The checksum is verified on the way.
   ```sh
   curl -fsSLO https://raw.githubusercontent.com/anomalyco/blood/v0.0.26/tools/install/install.sh
   echo "274a4dcb8b763c0f565110f77aa764f26b1d46dd071cbed569ecf195ede8adb3  install.sh" | sha256sum -c - && sh install.sh --version 0.0.26
   ```
2. Packages for Ubuntu 24.04:
   ```sh
   sudo apt install clang-19 lld-19 unzip mesa-vulkan-drivers libwayland-dev libxcb1-dev libxcb-randr0-dev libxkbcommon-dev libfreetype-dev libharfbuzz-dev libfontconfig-dev libdbus-1-dev
   ```
   Or for Arch:
   ```sh
   sudo pacman -S --needed clang lld unzip wayland libxcb libxkbcommon freetype2 harfbuzz fontconfig dbus
   ```
3. Build and start:
   ```sh
   ./build.sh
   ./ichr FOLDER
   ```

On Arch you can also run `cd arch && makepkg -si` after step 1. Then start it with `ichr FOLDER`.

On a Mac with Apple Silicon and macOS 15 or later, Blood and the Xcode Command Line Tools 16.3 or later are enough.

## Linux package

```sh
./build-linux.sh
```

You will find `ichr-VERSION-linux-x64.tar.gz` in `dist`, together with `SHA256SUMS.txt`. It needs the same things as `./build.sh`.

## Windows package

The Windows package is built on Linux.

```sh
# Ubuntu
sudo apt install clang-19 lld-19 llvm-19 mingw-w64 python3 zip
# Arch
sudo pacman -S --needed clang lld llvm mingw-w64-headers mingw-w64-crt python zip

./build-windows.sh
```

You will find `ichr-VERSION-windows-x64.zip` and `SHA256SUMS.txt` in `dist`. The script downloads the DirectX headers from Microsoft and verifies their checksum.

## What has been tested

* Ubuntu 24.04 with X11 and Wayland, also with the ready package
* Arch with Hyprland, with the ready package
* Windows 11 in a virtual machine, without Blood installed

`makepkg` on Arch, macOS and arm64 have not been tested yet. If you try one of them, I would love to hear about it in an [issue](https://github.com/Robby56962354/ichr/issues).

## Layout

| Place | Content |
|:--|:--|
| `app/buffer.blood` | text, selection, undo, search |
| `app/state.blood` | state, command list, compiler errors |
| `app/update.blood` | what each action does |
| `app/files.blood`, `app/settings.blood` | project folder, Git, settings |
| `app/trust.blood` | trusted folders |
| `app/backup.blood` | backups of unsaved text |
| `app/system.blood` | everything that differs on Windows |
| `app/term.blood` | terminals, agents, changes on disk |
| `app/index.blood`, `app/complete.blood` | reading declarations, suggestions |
| `app/view.blood`, `app/theme.blood` | drawing and colours |
| `windows/`, `build-windows.sh` | Windows package |
| `pkg/` | packages from Blood 0.0.26 under MIT |

`pkg/` comes without the mobile and web parts, the examples and some tests. These files were changed:

* `pkg/pty/pty.blood`: `PtyGuard` is not `linear`, because `ui.app.Runner` does not accept linear values
* `pkg/ui/terminal/transport.blood` and `package.blood`: no WebSocket, so `http` and TLS are not needed
* `pkg/vt/package.blood`: without the dependency `terminal`, which only tests need
* `pkg/ui/terminal/workspaces.blood` and `README.md`: comments only

Run the tests with `blood test app`. Create the standard library list again with `./ichr --index BLOOD-SOURCES/std data/std.txt`.
