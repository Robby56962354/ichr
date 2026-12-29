# Manual

<p><a href="README.en.md">Back to the README</a> &nbsp;·&nbsp; <a href="HANDBUCH.md">Deutsch</a> &nbsp;·&nbsp; <b>English</b></p>

## Keys

`Ctrl+Shift+P` shows all commands with their keys. On a Mac, use Cmd for Ctrl.

| Key | Effect |
|:--|:--|
| `Ctrl+P`, `Ctrl+R`, `F12` | file in the project, symbol in the file, go to declaration |
| `Ctrl+F`, `Ctrl+Shift+F` | find and replace in the file, search the project |
| `Ctrl+D`, `Ctrl+Click`, `Alt+Shift+Up` or `Down` | another cursor |
| `Ctrl+K`, then `Right` | split or join the view |
| `Ctrl+K`, then `Ctrl+Right` | go to the other half |
| `F4`, `Shift+F4`, `Ctrl+Shift+A` | terminal, new terminal, agent |
| `Ctrl+/`, `Ctrl+Shift+D`, `Ctrl+Shift+K`, `Ctrl+J` | comment, duplicate, delete, join lines |
| `Ctrl+B`, `F2` | file tree, rename |
| `F5`, `F6`, `F7`, `F8` | run, test, check, next error |

Running, testing and checking need [Blood](https://github.com/anomalyco/blood) to be installed. Before `F5`, `F6` and `F7`, Ichr saves all changed files. When you save yourself, Ichr checks the project in the background, leaves other unsaved files alone and writes errors behind the line.

## Suggestions

Enter or Tab accepts a suggestion, Esc closes the list, `Ctrl+Space` opens it. After a dot, Ichr goes by the type in front of it. With nested generics, `for` variables and closures this often does not work, and you will see matching names from all types.

## Terminal

* `Ctrl+Shift+C` copies, `Ctrl+Shift+V` pastes, `Ctrl+Shift+F` searches.
* `Ctrl+Click` on `file:line` opens the place in the editor.
* You can drag the upper edge with the mouse.

## Agents

`Ctrl+Shift+A` starts an external agent. You decide which one: type the command, press Enter, done. Ichr remembers it. **Eigene Befehle bearbeiten** opens the list, with one line for each agent:

```
My agent = command --option "text with spaces"
```

* When an agent changes a file, Ichr reloads it. In Git projects it also jumps to the place and marks it at the edge.
* With `ichr zeige FILE:FROM-TO "note"` an agent can show you a place. `{hinweis}` in your command explains to it how that works, in German.
* If you have unsaved changes, your text stays. When you save, Ichr asks which version to keep.
* An external agent can send content to its provider as soon as you start it.

## Unsaved text

Ichr backs up unsaved text a few seconds after a change, also in tabs without a file name. If Ichr crashes or you log out, it asks at the next start:

* **Wiederherstellen** (restore) opens the text as an unsaved tab. Your file only changes when you save. If another program has changed it in the meantime, Ichr asks first.
* **Verwerfen** (discard) deletes the backup.
* **Später** (later) keeps it and asks again at the next start.

The backups are in `~/.local/state/ichr/sicherung` or in `$XDG_STATE_HOME/ichr/sicherung`, on Windows in `%LOCALAPPDATA%\Ichr\Sicherung`. On Linux only your user can read the folder. Ichr deletes a backup as soon as you save, close the tab without saving, or quit Ichr. The text in it is not encrypted. Damaged backups get the ending `.defekt` and stay there.

## Deleted files

If another program deletes or moves an open file, Ichr says so at the bottom. The text stays open and counts as unsaved. `Ctrl+S` asks before it creates the file again.

## Trust

The Git settings of a project can start programs. So when you open a new folder with Git or a Blood package, Ichr asks **Vertraust du diesem Ordner?** (do you trust this folder?)

* **Ja, merken** (yes, remember) applies for good, **Nur dieses Mal** (only this time) until you quit.
* With **Nein** (no), Ichr starts neither Git nor the check on saving there. Editing, searching and the file tree still work, only the colours and marks from Git are missing. Ichr asks again at the next start.
* You start `F5`, `F6`, `F7` and the terminal yourself. They always work.

Trust applies to the whole project that the folder belongs to. It does not apply to folders above it, nor to another Git project inside it.

To take it back, open **Bearbeiten**, **Vertraute Ordner**, delete the line and save. Or pick **Diesem Ordner vertrauen** in the command palette and then **Nein**.

## Settings

Everything is plain text in `~/.config/ichr`, on Windows in `%APPDATA%\Ichr`.

* `config`: style, font size, minimap and last session. Ichr rewrites this file when it closes.
* `farben`: your own colours, for example `accent = #00ff88` under `[schwarz]`. Applies as soon as you save.
* `bausteine`: your own snippets. `## word: description`, with the text below. `¦` marks the stops for Tab.
* `vertraut`: folders you trust, one path per line.

You can also open `farben`, `bausteine` and `vertraut` from the menu **Bearbeiten**.

## Windows

`ichr.exe` is the editor. `ichr.com` is the same program for the terminal. Ichr looks for Blood in `%LOCALAPPDATA%\Programs\Blood`, in `%USERPROFILE%\.blood` and in the `PATH`. It needs Windows 10 version 1809 or later.

## Not there yet

Code folding, loadable packages, editing together and a settings page.
