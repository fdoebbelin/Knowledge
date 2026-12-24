---
id: 202612241614
title: Ein Obsidian-Vault in Git teilt Einstellungen, aber nicht den Fensterzustand
type: zettel
tags:
  - git
  - wissensmanagement
created: 2026-12-24
---

Ein Obsidian-Vault ist ein Ordner mit Textdateien und lässt sich gut mit Git zwischen Rechnern abgleichen. Im Unterordner `.obsidian/` liegt aber zweierlei:

- **Einstellungen**, die überall gleich sein sollen: Linkformat, Tastenkürzel, aktivierte Erweiterungen.
- **Zustand** dieses einen Rechners: geöffnete Notizen und Fensteraufteilung. Er ändert sich bei der Arbeit ständig und führt zu Konflikten ohne Inhalt.

Den Zustand schließt man aus, den Rest nimmt man mit:

```gitignore
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/cache
.trash/
```

`.trash/` ist der Papierkorb des Vaults. Erweiterungen können weitere Zwischenspeicher anlegen. Ihre Einstellungen stehen in `.obsidian/plugins/<name>/data.json`. Dort können auch Zugangsdaten liegen, deshalb vor dem ersten Commit hineinsehen.

## Wenn die Datei schon im Repository ist

`.gitignore` wirkt nur auf Dateien, die Git noch nicht verfolgt. Eine schon aufgenommene Datei erscheint weiter als geändert, bis man sie herausnimmt:

```bash
git rm --cached .obsidian/workspace.json
```

Auf dem eigenen Rechner bleibt sie liegen. Auf den anderen löscht Git sie beim nächsten Pull; das kostet dort nur die Fensteraufteilung.

Das Verhalten von Git ist getestet. Die Liste der Dateien stammt aus einem Entwurf und ist nicht vollständig geprüft.

## Verbindungen

- [[Obsidian schreibt seine Einstellungsdateien ohne Zeilenumbruch am Ende]] – warum auch die geteilten Einstellungen unruhig sein können
- [[Zeilenenden legt man mit .gitattributes für alle fest]] – die zweite Datei, die in ein gemeinsames Vault gehört
- [[Aus einem ausgeschlossenen Ordner kann .gitignore nichts wieder freigeben]] – warum man nicht den ganzen Ordner ausschließt und dann Ausnahmen macht
- [[Ein gepushtes Geheimnis muss man austauschen]] – falls doch Zugangsdaten hineingeraten sind

## Quellen

- Git-Dokumentation: [gitignore](https://git-scm.com/docs/gitignore)
- Eigener Test zu `.gitignore`, 2026-12-24
