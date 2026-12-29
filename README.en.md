<p align="center"><img src="bilder/kopf-puls.gif" alt="The Ichr logo with a heartbeat"></p>

<h1 align="center">Ichr</h1>
<p align="center"><a href="README.md">Deutsch</a> &nbsp;·&nbsp; <b>English</b></p>
<p align="center">The little editor for <a href="https://github.com/anomalyco/blood">Blood</a>. Written in Blood itself.</p>

<p align="center"><a href="https://github.com/Robby56962354/ichr/releases/latest"><img src="https://img.shields.io/badge/Windows-Download-d70d3a?style=for-the-badge&labelColor=0d0d0d" alt="Download for Windows"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-d70d3a?style=for-the-badge&labelColor=0d0d0d" alt="MIT license"></a></p>

<p align="center"><img src="bilder/schreiben.gif" alt="Writing code in Ichr"></p>

## What you get

* **Suggestions while you type** from your file, your project and the standard library
* **A real terminal** in the same window, one press of `F4` away
* **Four styles**, plus your own colours in a plain text file
* **Search** across the whole project and multiple cursors
* **Room for your agent**, you just enter your own command
* **No Electron**, the download is about 5 MB

The menus are in German for now. The pictures here come from a German Windows as well, but the steps are the same.

## Install

<details open>
<summary><b>Windows with the mouse</b></summary>
<br>

<p align="center"><img src="bilder/explorer.gif" alt="Installing with File Explorer"></p>

1. Get `ichr-0.4.1-windows-x64.zip` from the [download page](https://github.com/Robby56962354/ichr/releases/latest).
2. Right click the file and choose **Extract All**.
3. Open the folder `Ichr` and start `ichr`, the one with the drop as its icon.
4. Pick a style. That is all.

</details>

<details>
<summary><b>Windows with PowerShell</b></summary>
<br>

<p align="center"><img src="bilder/powershell.gif" alt="Installing with PowerShell"></p>

```powershell
cd ~\Downloads
Invoke-WebRequest https://github.com/Robby56962354/ichr/releases/download/v0.4.1/ichr-0.4.1-windows-x64.zip -OutFile ichr-0.4.1-windows-x64.zip
Get-FileHash ichr-0.4.1-windows-x64.zip | Format-List Hash
Expand-Archive ichr-0.4.1-windows-x64.zip $env:LOCALAPPDATA\Programs
& $env:LOCALAPPDATA\Programs\Ichr\ichr.exe
```

| Line | What it does |
|:--|:--|
| `cd` | goes to your Downloads folder |
| `Invoke-WebRequest` | downloads the ZIP from GitHub |
| `Get-FileHash` | shows the checksum. It has to match the one in `SHA256SUMS.txt` next to the download |
| `Expand-Archive` | unpacks everything to `Programs\Ichr` in your user folder |
| `&` | starts Ichr |

</details>

<details>
<summary><b>Linux</b></summary>
<br>

```sh
./build.sh
./ichr FOLDER
```

On Arch, `cd arch && makepkg -si` works too. [BAUEN.en.md](BAUEN.en.md) lists the packages you need for building.

</details>

> [!NOTE]
> **Windows says the app is unknown?** That can happen, because Ichr is new and not signed. **More info** and then **Run anyway** will take you further. If you have doubts, feel free to test the ZIP on [VirusTotal](https://www.virustotal.com) first.

## Terminal and editor talk to each other

<p align="center"><img src="bilder/terminal.gif" alt="The terminal points to a line in the editor"></p>

## Four styles

<p align="center"><img src="bilder/stile.gif" alt="The four styles one after another"></p>

## Keys

| Key | What happens |
|:--|:--|
| `Ctrl+P` | open a file in the project |
| `Ctrl+Shift+P` | show all commands |
| `Ctrl+Shift+F` | search the whole project |
| `Ctrl+D` | also edit the next match |
| `F4` | show or hide the terminal |
| `F5` | run your program with Blood |

The [manual](HANDBUCH.en.md) has more about keys, agents and settings.

## Logo and developer

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="bilder/logo-fuer-dunkel.svg"><img src="bilder/logo-fuer-hell.svg" alt="The Ichr logo" width="110"></picture></p>

Ichr is made by [**Robby56962354**](https://github.com/Robby56962354). The logo is a drop with a red stream running through it. The name comes from ichor, the blood of the Greek gods, which makes it a good match for a language called Blood.

Found a bug or have a wish? Open an [issue](https://github.com/Robby56962354/ichr/issues). Please report security problems privately, as described in [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE). You may use, change and share Ichr. Fonts and other third party parts are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
