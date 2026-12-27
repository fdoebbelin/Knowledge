---
id: 202612270742
title: Ein post-receive-Hook hält einen Ordner auf dem Stand eines Branches
type: zettel
tags:
  - git
created: 2026-12-27
---

Ein Bare-Repository auf einem Server enthält keine ausgecheckten Dateien. Soll dort trotzdem immer der aktuelle Stand als Ordner liegen, etwa für eine Website oder zum Lesen im Browser, erledigt das ein **Hook**: ein Skript, das Git nach jedem Push ausführt.

`hooks/post-receive` im Bare-Repository, ausführbar gemacht mit `chmod +x`:

```sh
#!/bin/sh
ZIEL="$HOME/lesen/projekt"
while read -r alt neu ref; do
  [ "$ref" = "refs/heads/main" ] || continue
  git --work-tree="$ZIEL" checkout -f main
done
```

Git übergibt dem Skript je Branch eine Zeile mit altem Commit, neuem Commit und Name. Der Zielordner muss vorhanden sein.

## Die Falle mit dem Punkt

Naheliegend ist auch `checkout -f main -- .`. Diese Form schreibt aber nur Dateien und entfernt keine: Was im Repository gelöscht wurde, bleibt im Ordner liegen. Ohne `-- .` verschwindet es.

Umgekehrt räumt der Hook nicht auf, was Git nie kannte. Eine von Hand abgelegte Datei bleibt. Änderungen an versionierten Dateien überschreibt `-f` dagegen ohne Rückfrage. Der Ordner ist also nur zum Lesen da.

Getestet mit Git 2.56 in einem lokalen Bare-Repository, nicht auf einem gemieteten Server.

## Verbindungen

- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – das Repository, in dem der Hook liegt
- [[Beim Einrichten einer Web-App kommt der öffentliche Ordner zuletzt]] – was zu beachten ist, wenn der Ordner im Web erreichbar ist
- [[Nushell-Hooks reagieren auf Verzeichniswechsel und Prompt]] – dieselbe Idee in der Shell

## Quellen

- Git-Dokumentation: [githooks](https://git-scm.com/docs/githooks) und [git checkout](https://git-scm.com/docs/git-checkout)
- Eigener Test, 2026-12-27
