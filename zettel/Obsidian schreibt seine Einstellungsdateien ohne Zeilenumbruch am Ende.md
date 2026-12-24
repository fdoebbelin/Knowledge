---
id: 202612161059
title: Obsidian schreibt seine Einstellungsdateien ohne Zeilenumbruch am Ende
type: zettel
tags:
  - git
  - wissensmanagement
created: 2026-12-16
---

Liegt ein Obsidian-Vault in einem Git-Repository, gehören die Einstellungen unter `.obsidian/` oft dazu: Linkformat, Vorlagenordner, ausgeschlossene Ordner. Dann kann eine dieser Dateien immer wieder als geändert erscheinen, obwohl niemand etwas umgestellt hat:

```text
 M .obsidian/app.json
```

Der Diff zeigt nur:

```text
\ No newline at end of file
```

Obsidian schreibt seine JSON-Dateien **ohne Zeilenumbruch am Ende**. Hat ein Editor oder ein Werkzeug die Datei mit Umbruch ins Repository gebracht, nimmt Obsidian ihn beim nächsten Speichern wieder weg, und der Unterschied taucht immer wieder auf.

## Abhilfe

Die Fassung committen, die Obsidian schreibt. Danach bleibt die Datei ruhig, solange niemand sie mit einem anderen Werkzeug neu speichert. Editoren, die beim Speichern einen Umbruch am Ende ergänzen, sollten diese Dateien nicht anfassen.

`.obsidian/` deshalb ganz aus dem Repository zu nehmen, ist keine gute Lösung, wenn die Einstellungen zur Struktur des Vaults gehören. Dann müsste man sie auf jedem Rechner von Hand gleich halten.

Beobachtet in einem Vault unter Git. Am 2026-12-16 endeten in einem solchen Vault vier von fünf Dateien unter `.obsidian/` ohne Zeilenumbruch, nur `templates.json` mit. Ob Obsidian alle Einstellungsdateien so schreibt, ist nicht geprüft.

## Verbindungen

- [[Ein Obsidian-Vault in Git teilt Einstellungen, aber nicht den Fensterzustand]] – was unter `.obsidian/` ins Repository gehört und was nicht
- [[Zeilenenden legt man mit .gitattributes für alle fest]] – unsichtbare Unterschiede zwischen Windows und Linux
- [[Editoren ersetzen eine Datei beim Speichern oder überschreiben sie]] – auch dort entscheidet das speichernde Programm, was genau auf der Platte landet
- [[Meta Bind verbindet Eingabefelder mit den Eigenschaften einer Notiz]] – eine Erweiterung, deren Einstellungen ebenfalls unter `.obsidian/` liegen

## Quellen

- Eigene Beobachtung, 2026-12-15 und 2026-12-16
