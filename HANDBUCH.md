# Handbuch

<p><a href="README.md">Zurück zur README</a> &nbsp;·&nbsp; <b>Deutsch</b> &nbsp;·&nbsp; <a href="HANDBUCH.en.md">English</a></p>

## Tasten

`Strg+Umschalt+P` zeigt alle Befehle mit ihren Tasten. Auf dem Mac steht Cmd für Strg.

| Taste | Wirkung |
|:--|:--|
| `Strg+P`, `Strg+R`, `F12` | Datei im Projekt, Symbol in der Datei, zur Deklaration |
| `Strg+F`, `Strg+Umschalt+F` | in der Datei suchen und ersetzen, im Projekt suchen |
| `Strg+D`, `Strg+Klick`, `Alt+Umschalt+Hoch` oder `Runter` | weiterer Cursor |
| `Strg+K`, dann `Rechts` | Ansicht teilen oder vereinen |
| `Strg+K`, dann `Strg+Rechts` | in die andere Hälfte |
| `F4`, `Umschalt+F4`, `Strg+Umschalt+A` | Terminal, neues Terminal, Agent |
| `Strg+/`, `Strg+Umschalt+D`, `Strg+Umschalt+K`, `Strg+J` | Kommentar, Zeile verdoppeln, löschen, verbinden |
| `Strg+B`, `F2` | Dateibaum, umbenennen |
| `F5`, `F6`, `F7`, `F8` | starten, testen, prüfen, nächster Fehler |

Zum Starten, Testen und Prüfen muss [Blood](https://github.com/anomalyco/blood) installiert sein. Vor `F5`, `F6` und `F7` speichert Ichr alle geänderten Dateien. Speicherst du selbst, prüft Ichr das Projekt im Hintergrund, lässt andere ungespeicherte Dateien in Ruhe und schreibt Fehler hinter die Zeile.

## Vorschläge

Eingabe oder Tab setzt einen Vorschlag ein, Esc schließt die Liste, `Strg+Leertaste` öffnet sie. Nach einem Punkt richtet sich Ichr nach dem Typ davor. Bei verschachtelten Generics, `for` Variablen und Closures klappt das oft nicht, dann siehst du passende Namen aller Typen.

## Terminal

* `Strg+Umschalt+C` kopiert, `Strg+Umschalt+V` fügt ein, `Strg+Umschalt+F` sucht.
* `Strg+Klick` auf `datei:zeile` öffnet die Stelle im Editor.
* Den oberen Rand kannst du mit der Maus ziehen.

## Agenten

`Strg+Umschalt+A` startet einen externen Agenten. Welcher das ist, legst du selbst fest: Befehl eintippen, Eingabe drücken, fertig. Ichr merkt ihn sich. **Eigene Befehle bearbeiten** öffnet die Liste mit einer Zeile je Agent:

```
Mein Agent = befehl --option "Text mit Leerzeichen"
```

* Ändert ein Agent eine Datei, lädt Ichr sie neu, springt in Git Projekten zur Stelle und markiert sie am Rand.
* Mit `ichr zeige DATEI:VON-BIS "Hinweis"` kann ein Agent dir eine Stelle zeigen. `{hinweis}` in deinem Befehl erklärt ihm, wie das geht.
* Hast du ungespeicherte Änderungen, bleibt dein Text stehen. Beim Speichern fragt Ichr, welche Fassung gilt.
* Ein externer Agent kann Inhalte an seinen Anbieter senden, sobald du ihn startest.

## Ungespeicherter Text

Ichr sichert ungespeicherten Text wenige Sekunden nach der Änderung, auch in Tabs ohne Dateinamen. Stürzt Ichr ab oder meldest du dich ab, fragt es beim nächsten Start:

* **Wiederherstellen** öffnet den Text als ungespeicherten Tab. Deine Datei ändert sich erst, wenn du speicherst. Hat sie inzwischen ein anderes Programm geändert, fragt Ichr vorher nach.
* **Verwerfen** löscht die Sicherung.
* **Später** lässt sie liegen und fragt beim nächsten Start noch einmal.

Die Sicherungen liegen in `~/.local/state/ichr/sicherung` oder in `$XDG_STATE_HOME/ichr/sicherung`, unter Windows in `%LOCALAPPDATA%\Ichr\Sicherung`. Unter Linux kann nur dein Benutzer den Ordner lesen. Ichr löscht eine Sicherung, sobald du speicherst, den Tab ohne zu speichern schließt oder Ichr beendest. Der Text darin ist nicht verschlüsselt. Beschädigte Sicherungen bekommen die Endung `.defekt` und bleiben liegen.

## Gelöschte Dateien

Löscht oder verschiebt ein anderes Programm eine offene Datei, meldet Ichr das unten. Der Text bleibt offen und gilt als ungespeichert. `Strg+S` legt die Datei erst nach Rückfrage neu an.

## Vertrauen

Die Git Einstellungen eines Projekts können Programme starten. Öffnest du einen neuen Ordner mit Git oder einem Blood Paket, fragt Ichr deshalb: **Vertraust du diesem Ordner?**

* **Ja, merken** gilt für immer, **Nur dieses Mal** bis zum Beenden.
* Bei **Nein** startet Ichr dort weder Git noch die Prüfung beim Speichern. Bearbeiten, Suchen und Dateibaum gehen weiter, es fehlen nur die Farben und Markierungen von Git. Beim nächsten Start fragt Ichr wieder.
* `F5`, `F6`, `F7` und das Terminal startest du selbst. Sie gehen immer.

Das Vertrauen gilt für das ganze Projekt, zu dem der Ordner gehört. Für Ordner darüber gilt es nicht, und auch nicht für ein fremdes Git Projekt, das darin liegt.

Zurücknehmen kannst du es unter **Bearbeiten**, **Vertraute Ordner**: Zeile löschen und speichern. Oder du wählst in der Befehlspalette **Diesem Ordner vertrauen** und dann **Nein**.

## Einstellungen

Alles liegt als Text in `~/.config/ichr`, unter Windows in `%APPDATA%\Ichr`.

* `config`: Stil, Schriftgröße, Minimap und letzte Sitzung. Ichr schreibt die Datei beim Beenden neu.
* `farben`: eigene Farben, zum Beispiel `accent = #00ff88` unter `[schwarz]`. Gilt ab dem Speichern.
* `bausteine`: eigene Textbausteine. `## wort: Beschreibung`, darunter der Text. `¦` markiert Stellen für Tab.
* `vertraut`: Ordner, denen du vertraust, ein Pfad je Zeile.

`farben`, `bausteine` und `vertraut` öffnest du auch über das Menü **Bearbeiten**.

## Windows

`ichr.exe` ist der Editor. `ichr.com` ist dasselbe Programm für das Terminal. Blood wird in `%LOCALAPPDATA%\Programs\Blood`, in `%USERPROFILE%\.blood` und im `PATH` gesucht. Ichr läuft ab Windows 10 Version 1809.

## Noch nicht drin

Code falten, nachladbare Pakete, gemeinsames Bearbeiten und eine Seite für Einstellungen.
