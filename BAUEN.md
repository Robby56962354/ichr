# Ichr selbst bauen

<p><a href="README.md">Zurück zur README</a> &nbsp;·&nbsp; <b>Deutsch</b> &nbsp;·&nbsp; <a href="BAUEN.en.md">English</a></p>

## Linux

1. Blood 0.0.26 installieren. Die Prüfsumme wird dabei kontrolliert.
   ```sh
   curl -fsSLO https://raw.githubusercontent.com/anomalyco/blood/v0.0.26/tools/install/install.sh
   echo "274a4dcb8b763c0f565110f77aa764f26b1d46dd071cbed569ecf195ede8adb3  install.sh" | sha256sum -c - && sh install.sh --version 0.0.26
   ```
2. Pakete für Ubuntu 24.04:
   ```sh
   sudo apt install clang-19 lld-19 unzip mesa-vulkan-drivers libwayland-dev libxcb1-dev libxcb-randr0-dev libxkbcommon-dev libfreetype-dev libharfbuzz-dev libfontconfig-dev libdbus-1-dev
   ```
   Oder für Arch:
   ```sh
   sudo pacman -S --needed clang lld unzip wayland libxcb libxkbcommon freetype2 harfbuzz fontconfig dbus
   ```
3. Bauen und starten:
   ```sh
   ./build.sh
   ./ichr ORDNER
   ```

Unter Arch kannst du nach Schritt 1 auch `cd arch && makepkg -si` nehmen. Danach startet `ichr ORDNER`.

Auf dem Mac ab macOS 15 mit Apple Silicon reichen Blood und die Xcode Command Line Tools ab 16.3.

## Linux Paket

```sh
./build-linux.sh
```

Danach liegt `ichr-VERSION-linux-x64.tar.gz` in `dist`, zusammen mit `SHA256SUMS.txt`. Es braucht dasselbe wie `./build.sh`.

## Windows Paket

Das Paket für Windows wird unter Linux gebaut.

```sh
# Ubuntu
sudo apt install clang-19 lld-19 llvm-19 mingw-w64 python3 zip
# Arch
sudo pacman -S --needed clang lld llvm mingw-w64-headers mingw-w64-crt python zip

./build-windows.sh
```

Danach liegen `ichr-VERSION-windows-x64.zip` und `SHA256SUMS.txt` in `dist`. Das Skript lädt die DirectX Header von Microsoft und kontrolliert ihre Prüfsumme.

## Was getestet ist

* Ubuntu 24.04 mit X11 und Wayland, auch mit dem fertigen Paket
* Arch mit Hyprland, mit dem fertigen Paket
* Windows 11 in einer virtuellen Maschine, dort ohne installiertes Blood

`makepkg` unter Arch, macOS und arm64 sind noch nicht getestet. Wenn du es dort ausprobierst, freue ich mich über ein [Issue](https://github.com/Robby56962354/ichr/issues).

## Aufbau

| Ort | Inhalt |
|:--|:--|
| `app/buffer.blood` | Text, Auswahl, Rückgängig, Suche |
| `app/state.blood` | Zustand, Befehlsliste, Fehler vom Compiler |
| `app/update.blood` | was jede Aktion tut |
| `app/files.blood`, `app/settings.blood` | Projektordner, Git, Einstellungen |
| `app/trust.blood` | vertraute Ordner |
| `app/backup.blood` | Sicherung von ungespeichertem Text |
| `app/system.blood` | alles, was unter Windows anders ist |
| `app/term.blood` | Terminals, Agenten, Änderungen auf der Platte |
| `app/index.blood`, `app/complete.blood` | Deklarationen lesen, Vorschläge |
| `app/view.blood`, `app/theme.blood` | Darstellung und Farben |
| `windows/`, `build-windows.sh` | Paket für Windows |
| `pkg/` | Pakete aus Blood 0.0.26 unter MIT |

In `pkg/` fehlen die Teile für Mobilgeräte und Web, die Beispiele und einige Tests. Geändert sind:

* `pkg/pty/pty.blood`: `PtyGuard` ist nicht `linear`, weil `ui.app.Runner` keine linearen Werte annimmt
* `pkg/ui/terminal/transport.blood` und `package.blood`: ohne WebSocket, damit `http` und TLS wegfallen
* `pkg/vt/package.blood`: ohne die Abhängigkeit `terminal`, die nur Tests brauchen
* `pkg/ui/terminal/workspaces.blood` und `README.md`: nur Kommentare

Tests laufen mit `blood test app`. Die Liste der Standardbibliothek entsteht neu mit `./ichr --index BLOOD-QUELLEN/std data/std.txt`.
