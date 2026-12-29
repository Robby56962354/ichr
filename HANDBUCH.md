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

Zum Starten, Testen und Prüfen muss [Blood](https://github.com/anomalyco/blood) installiert sein. Ichr speichert vorher alle geänderten Dateien. Beim Speichern prüft Ichr das Projekt im Hintergrund und schreibt Fehler hinter die Zeile.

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

## Einstellungen

Alles liegt als Text in `~/.config/ichr`, unter Windows in `%APPDATA%\Ichr`.

* `config`: Stil, Schriftgröße, Minimap und letzte Sitzung. Ichr schreibt die Datei beim Beenden neu.
* `farben`: eigene Farben, zum Beispiel `accent = #00ff88` unter `[schwarz]`. Gilt ab dem Speichern.
* `bausteine`: eigene Textbausteine. `## wort: Beschreibung`, darunter der Text. `¦` markiert Stellen für Tab.

`farben` und `bausteine` öffnest du auch über das Menü **Bearbeiten**.

## Windows

`ichr.exe` ist der Editor. `ichr.com` ist dasselbe Programm für das Terminal. Blood wird in `%LOCALAPPDATA%\Programs\Blood`, in `%USERPROFILE%\.blood` und im `PATH` gesucht. Ichr läuft ab Windows 10 Version 1809.

## Noch nicht drin

Code falten, nachladbare Pakete, gemeinsames Bearbeiten und eine Seite für Einstellungen.
