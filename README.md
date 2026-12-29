<p align="center"><img src="bilder/kopf-puls.gif" alt="Das Logo von Ichr mit einem Herzschlag"></p>

<h1 align="center">Ichr</h1>
<p align="center"><b>Deutsch</b> &nbsp;·&nbsp; <a href="README.en.md">English</a></p>
<p align="center">Der kleine Editor für <a href="https://github.com/anomalyco/blood">Blood</a>, für Windows und Linux. Selbst in Blood geschrieben.</p>

<p align="center"><a href="https://github.com/Robby56962354/ichr/releases/latest"><img src="https://img.shields.io/badge/Windows-Herunterladen-d70d3a?style=for-the-badge&labelColor=0d0d0d" alt="Für Windows herunterladen"></a> <a href="https://github.com/Robby56962354/ichr/releases/latest"><img src="https://img.shields.io/badge/Linux-Herunterladen-d70d3a?style=for-the-badge&labelColor=0d0d0d" alt="Für Linux herunterladen"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/Lizenz-MIT-d70d3a?style=for-the-badge&labelColor=0d0d0d" alt="Lizenz MIT"></a></p>

<p align="center"><img src="bilder/schreiben.gif" alt="Ichr beim Schreiben"></p>

## Was du bekommst

* **Vorschläge beim Tippen** aus Datei, Projekt und Standardbibliothek
* **Ein echtes Terminal** im selben Fenster, mit `F4`
* **Vier Stile**, dazu eigene Farben als einfache Textdatei
* **Suche** im ganzen Projekt und mehrere Cursor
* **Platz für deinen Agenten**, du trägst nur deinen Befehl ein
* **Kein Electron**, der Download ist unter 10 MB groß

## Installieren

### Windows

<details open>
<summary><b>Mit der Maus</b></summary>
<br>

<p align="center"><img src="bilder/explorer.gif" alt="Installation mit dem Explorer"></p>

1. Lade `ichr-0.4.1-windows-x64.zip` von der [Downloadseite](https://github.com/Robby56962354/ichr/releases/latest).
2. Klick die Datei mit der rechten Maustaste an und wähle **Alle extrahieren**.
3. Öffne den Ordner `Ichr` und starte `ichr` mit dem Tropfen als Symbol.
4. Such dir einen Stil aus. Das war es.

</details>

<details>
<summary><b>Mit der PowerShell</b></summary>
<br>

<p align="center"><img src="bilder/powershell.gif" alt="Installation mit der PowerShell"></p>

```powershell
cd ~\Downloads
Invoke-WebRequest https://github.com/Robby56962354/ichr/releases/download/v0.4.1/ichr-0.4.1-windows-x64.zip -OutFile ichr-0.4.1-windows-x64.zip
Get-FileHash ichr-0.4.1-windows-x64.zip | Format-List Hash
Expand-Archive ichr-0.4.1-windows-x64.zip $env:LOCALAPPDATA\Programs
& $env:LOCALAPPDATA\Programs\Ichr\ichr.exe
```

| Zeile | Was sie macht |
|:--|:--|
| `cd` | wechselt in deinen Ordner Downloads |
| `Invoke-WebRequest` | lädt die ZIP von GitHub |
| `Get-FileHash` | zeigt die Prüfsumme. Sie muss zu der in `SHA256SUMS.txt` beim Download passen |
| `Expand-Archive` | entpackt alles nach `Programs\Ichr` in deinem Benutzerordner |
| `&` | startet Ichr |

</details>

> [!NOTE]
> **Windows sagt, die App ist unbekannt?** Das kann passieren, denn Ichr ist neu und nicht signiert. Über **Weitere Informationen** und **Trotzdem ausführen** geht es weiter. Bei Bedenken kannst du die ZIP gerne vorher auf [VirusTotal](https://www.virustotal.com) testen.

### Linux

<details open>
<summary><b>Mit dem fertigen Paket</b></summary>
<br>

<p align="center"><img src="bilder/linux.gif" alt="Installation unter Linux"></p>

```sh
cd ~/Downloads
curl -fLO https://github.com/Robby56962354/ichr/releases/download/v0.4.1/ichr-0.4.1-linux-x64.tar.gz
sha256sum ichr-0.4.1-linux-x64.tar.gz
tar -xzf ichr-0.4.1-linux-x64.tar.gz
cd ichr-0.4.1-linux-x64
./installieren.sh
```

| Zeile | Was sie macht |
|:--|:--|
| `cd` | wechselt in den Ordner Downloads und später in den entpackten Ordner |
| `curl` | lädt das Paket von GitHub |
| `sha256sum` | zeigt die Prüfsumme. Sie muss zu der in `SHA256SUMS.txt` beim Download passen |
| `tar` | entpackt das Paket |
| `./installieren.sh` | richtet Ichr nur für dich ein, ganz ohne `sudo` |

Danach findest du Ichr im Startmenü. Im Terminal öffnet `ichr ORDNER` deinen Ordner. Kennt dein Terminal den Befehl nicht, nimm `~/.local/bin/ichr ORDNER`.

Das Paket läuft auf 64 Bit Rechnern mit Ubuntu ab 24.04, Debian ab 13, Fedora ab 39 und Arch. Du brauchst einen Vulkan Treiber. Fehlt etwas, sagt dir das Skript, was es ist, und in `LIESMICH.txt` stehen die passenden Pakete.

Wieder loswerden geht mit `./installieren.sh --entfernen`. Deine Einstellungen bleiben dabei erhalten.

</details>

<details>
<summary><b>Selbst bauen</b></summary>
<br>

Dafür brauchst du zuerst Blood. Die Schritte und Pakete für Ubuntu und Arch stehen in [BAUEN.md](BAUEN.md). Danach reicht das:

```sh
git clone https://github.com/Robby56962354/ichr
cd ichr
./build.sh
./ichr ORDNER
```

| Zeile | Was sie macht |
|:--|:--|
| `git clone` | holt den Quellcode von GitHub |
| `cd` | wechselt in den Ordner |
| `./build.sh` | baut Ichr |
| `./ichr` | öffnet deinen Ordner im Editor |

Unter Arch baut und installiert `cd arch && makepkg -si` alles in einem Schritt, mit Eintrag im Startmenü.

</details>

## Terminal und Editor reden miteinander

<p align="center"><img src="bilder/terminal.gif" alt="Das Terminal zeigt eine Stelle im Editor"></p>

## Vier Stile

<p align="center"><img src="bilder/stile.gif" alt="Die vier Stile im Wechsel"></p>

## Tasten

| Taste | Was passiert |
|:--|:--|
| `Strg+P` | Datei im Projekt öffnen |
| `Strg+Umschalt+P` | alle Befehle zeigen |
| `Strg+Umschalt+F` | im ganzen Projekt suchen |
| `Strg+D` | nächste gleiche Stelle mit bearbeiten |
| `F4` | Terminal auf und zu |
| `F5` | Programm mit Blood starten |

Mehr zu Tasten, Agenten und Einstellungen steht im [Handbuch](HANDBUCH.md).

## Logo und Entwickler

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="bilder/logo-fuer-dunkel.svg"><img src="bilder/logo-fuer-hell.svg" alt="Das Logo von Ichr" width="110"></picture></p>

Ichr wird von [**Robby56962354**](https://github.com/Robby56962354) gebaut. Das Logo ist ein Tropfen, durch den ein roter Strom läuft. Der Name kommt von Ichor, dem Blut der griechischen Götter, und passt damit zur Sprache Blood.

Fehler und Wünsche gerne als [Issue](https://github.com/Robby56962354/ichr/issues). Sicherheitslücken bitte vertraulich, wie in [SECURITY.md](SECURITY.md) beschrieben.

## Lizenz

[MIT](LICENSE). Du darfst Ichr benutzen, ändern und weitergeben. Schriften und fremde Teile stehen in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
