---
id: 202612130950
title: git merge-tree zeigt Konflikte, bevor man zusammenführt
type: zettel
tags:
  - git
created: 2026-12-13
---

Ob ein Merge Konflikte bringt, erfährt man normalerweise erst, wenn man mittendrin steckt. `git merge-tree` rechnet das Zusammenführen durch, ohne Arbeitsverzeichnis und Index anzufassen:

```bash
git merge-tree --write-tree --name-only meine-arbeit main
```

Das Ergebnis steht im Exit-Code:

| Exit-Code | Bedeutung |
| --- | --- |
| 0 | konfliktfrei |
| 1 | es gibt Konflikte |
| andere | der Vergleich ist gescheitert |

Bei Konflikten folgen nach einer Prüfsumme in der ersten Zeile die Namen der betroffenen Dateien:

```text
0be1edfb0a9a5b9afa37447e5b3d6ae93d6261a5
check.md

Auto-merging check.md
CONFLICT (content): Merge conflict in check.md
```

Das eignet sich für Skripte und Agenten: erst prüfen, dem Menschen die Liste zeigen, dann zusammenführen. `--write-tree` gibt es seit Git 2.38.

Verglichen werden nur **Commits**. Änderungen, die noch nicht committet sind, fehlen in der Vorschau: Sie meldet dann „konfliktfrei“, obwohl der Konflikt nach dem nächsten Commit da ist. Vorher also in jedem beteiligten Arbeitsverzeichnis `git status` ansehen.

Ein Merge, der schon begonnen hat, lässt sich mit `git merge --abort` zurücknehmen. Die Vorschau erspart diesen Umweg.

Geprüft mit Git 2.56.

## Verbindungen

- [[Beim Rebase sind ours und theirs vertauscht]] – wenn der Konflikt da ist und man eine Seite wählen will
- [[Ein eigener Branch trennt die eigene Arbeit vom fremden Stand]] – dort lohnt die Vorschau vor jeder Übernahme
- [[Git-Worktrees geben jedem Agenten ein eigenes Arbeitsverzeichnis]] – dort prüft die Vorschau, ob sich parallele Arbeiten vertragen
- [[Je weniger umkehrbar eine Aktion ist, desto eher braucht ein Agent eine Freigabe]] – die Vorschau liefert die Grundlage für die Freigabe

## Quellen

- Git-Dokumentation: [git merge-tree](https://git-scm.com/docs/git-merge-tree)
