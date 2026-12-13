---
id: 202612131309
title: Ein neu gesetzter Git-Tag lässt das alte Tag-Objekt zurück
type: zettel
tags:
  - git
created: 2026-12-13
---

Ein annotierter Tag (`git tag -a`) ist ein eigenes Objekt, das auf einen Commit zeigt. Ändert man den Commit nachträglich mit `--amend`, wandert der Tag nicht mit: Er zeigt weiter auf die alte Fassung. Man muss ihn mit `-f` neu setzen.

```bash
git commit --amend
git tag -a -f v1 -m "Version 1"
```

Das alte Tag-Objekt bleibt dabei ohne Namen im Repository liegen. `git fsck` zeigt es an:

```text
dangling tag f383e6276572…
```

Das ist kein Schaden. Wer aber den ganzen Ordner samt `.git` als Archiv weitergibt, gibt die alte Fassung mit. Vorher aufräumen:

```bash
git reflog expire --expire=now --all
git gc --prune=now
git fsck
```

`git gc --prune=now` allein entfernt nur das Tag-Objekt. Den alten Commit hält noch das Reflog fest, deshalb die erste Zeile. Auch dann bleibt er, solange noch ein Name auf ihn zeigt, etwa `origin/main`, wenn er schon gepusht war. Nach dem Aufräumen lassen sich verworfene Stände aus diesem Repository nicht mehr zurückholen. Wer statt eines Archivs einen Klon über eine Remote-Adresse weitergibt, braucht das nicht: Übertragen wird nur, was über Branches und Tags erreichbar ist.

Geprüft in Wegwerf-Repositories.

## Verbindungen

- [[git fetch lässt einen vorhandenen Tag auf dem alten Stand]] – was andere von einem neu gesetzten Tag mitbekommen
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – warum `--amend` einen anderen Commit erzeugt, statt den alten zu ändern
- [[Eine gelöschte Datei bleibt in der Git-Historie]] – auch dort bleibt erhalten, was man für entfernt hält
- [[Git speichert gleichen Inhalt nur einmal]] – wie Git seine Objekte ablegt
- [[Git und Dateiablage]] – Strukturzettel zu diesem Thema

## Quellen

- Git-Dokumentation: [git-fsck](https://git-scm.com/docs/git-fsck)
