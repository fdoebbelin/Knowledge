---
id: 202612130951
title: Beim Rebase sind ours und theirs vertauscht
type: zettel
tags:
  - git
created: 2026-12-13
---

Bei einem Konflikt kann man für eine Datei komplett eine der beiden Fassungen nehmen:

```bash
git checkout --ours   -- datei.md
git checkout --theirs -- datei.md
```

Welche Fassung das ist, hängt davon ab, ob man merged oder rebased:

| | `--ours` | `--theirs` |
| --- | --- | --- |
| `git merge main` | eigene Arbeit | Stand von `main` |
| `git rebase main` | Stand von `main` | eigene Arbeit |

Der Grund liegt im Ablauf. Beim Merge steht man auf dem eigenen Branch und holt den anderen dazu. Beim Rebase stellt sich Git zuerst auf den neuen Stand und spielt dann die eigenen Commits nacheinander darauf ab. „Unsere“ Seite ist dann die, auf der Git gerade steht, und die eigenen Commits kommen von außen dazu.

Das gilt auch für `git pull --rebase`. Wer dort aus Gewohnheit `--ours` wählt, um die eigene Fassung zu behalten, verwirft sie.

Beide Schalter ersetzen die **ganze Datei**, auch Stellen ohne Konflikt. Vor dem Weitermachen hilft ein Blick in die Datei.

Geprüft mit Git 2.56.

## Verbindungen

- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – der Ablauf, aus dem die Vertauschung folgt
- [[git merge-tree zeigt Konflikte, bevor man zusammenführt]] – vorher wissen, welche Dateien betroffen sind

## Quellen

- Git-Dokumentation: [git checkout, --ours und --theirs](https://git-scm.com/docs/git-checkout)
