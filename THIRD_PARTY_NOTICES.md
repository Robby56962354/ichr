# Hinweise zu fremden Bestandteilen

Ichr selbst steht unter der MIT-Lizenz, siehe [LICENSE](LICENSE). Die folgenden Bestandteile stammen von anderen.

## Farben der Stile Klassisch und Weiß

Die Farben in `app/theme.blood` beruhen auf One Dark und One Light aus dem Editor Atom von GitHub, einige sind angepasst. Alle vier Projekte stehen unter der MIT-Lizenz:

- [one-dark-ui](https://github.com/atom/one-dark-ui): Copyright (c) 2014 GitHub Inc.
- [one-light-ui](https://github.com/atom/one-light-ui): Copyright (c) 2014 GitHub Inc.
- [one-dark-syntax](https://github.com/atom/one-dark-syntax): Copyright (c) 2016 GitHub Inc.
- [one-light-syntax](https://github.com/atom/one-light-syntax): Copyright (c) 2016 GitHub Inc.

> Permission is hereby granted, free of charge, to any person obtaining
> a copy of this software and associated documentation files (the
> "Software"), to deal in the Software without restriction, including
> without limitation the rights to use, copy, modify, merge, publish,
> distribute, sublicense, and/or sell copies of the Software, and to
> permit persons to whom the Software is furnished to do so, subject to
> the following conditions:
>
> The above copyright notice and this permission notice shall be
> included in all copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
> EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
> MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
> NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
> LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
> OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
> WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Blood v0.0.26

Die Pakete für Oberfläche und Terminal, die Laufzeit und die Vorschlagsliste `data/std.txt` stammen aus [Blood](https://github.com/anomalyco/blood) v0.0.26, MIT-Lizenz: [Blood-LICENSE.txt](licenses/Blood-LICENSE.txt). Einige Dateien sind angepasst. Blood enthält selbst fremde Bestandteile, darunter Tabellen von Unicode und Ghostty:

- [blood-THIRD-PARTY-NOTICES.md](licenses/blood-THIRD-PARTY-NOTICES.md): vollständige Hinweise von Blood v0.0.26. Nicht jeder dort genannte Teil steckt in Ichr. Nur die beiden Verweise auf Lizenzdateien sind an die Dateinamen hier angepasst.
- [blood-UNICODE-LICENSE.txt](licenses/blood-UNICODE-LICENSE.txt): Unicode License V3

## Schriften

- Rajdhani, SIL Open Font License 1.1: [OFL.txt](fonts/OFL.txt)
- Octicons 4.4.0, Copyright (c) GitHub, Inc., SIL Open Font License 1.1: [octicons-LICENSE.txt](fonts/octicons-LICENSE.txt)

## Nur im Windows-Paket

- Laufzeit von mingw-w64: `licenses/mingw-w64-LICENSE.txt` im Paket, `windows/mingw-w64-LICENSE.txt` im Quellcode
- DirectX-Headers von Microsoft, MIT-Lizenz: `licenses/DirectX-Headers-LICENSE.txt` im Paket. Der Bau lädt sie mit den Headern.

## Nur unter Linux

- wgpu-native v29.0.0.0, MIT-Lizenz oder Apache License 2.0, hier unter der MIT-Lizenz: [wgpu-native-LICENSE.txt](licenses/wgpu-native-LICENSE.txt). `build.sh` lädt die Bibliothek.
