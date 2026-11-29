---
id: 202611291542
title: Mit pull.ff only spult git pull nur vor
type: zettel
tags:
  - git
created: 2026-11-29
herkunft: 02-Tech/Git/Cheatsheet_ Branching mit Git.md
---

Ein **Fast-forward** liegt vor, wenn der eigene Branch keine zusätzlichen Commits hat: Git muss nur den Zeiger auf den neueren Stand weiterschieben. Mit dieser Einstellung tut `git pull` ausschließlich das:

```bash
git config --global pull.ff only
```

Sind eigener Branch und Remote auseinandergelaufen, bricht der Pull ab:

```text
fatal: Not possible to fast-forward, aborting.
```

Dabei ist nur das Holen passiert, am eigenen Branch ändert sich nichts. Man entscheidet dann selbst zwischen Rebase (`git pull --rebase`) und Merge (`git pull --no-rebase`). So entsteht kein Merge-Commit nebenbei.

Die Dokumentation von Git 2.56 nennt dieses Verhalten bereits als Standard. Ältere Versionen verhalten sich anders. Wer die Einstellung setzt, legt das Verhalten unabhängig von der Version fest.

## Gegenstück beim Mergen

```bash
git config --global merge.ff false
```

Damit legt `git merge` auch dann einen Merge-Commit an, wenn Vorspulen möglich wäre. In der Historie bleibt sichtbar, welche Commits zusammen aus einem Branch kamen. Beim Pull hat `pull.ff` Vorrang vor `merge.ff`.

## Verbindungen

- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – eine der beiden Wahlen nach dem Abbruch
- [[Ein Upstream-Branch erspart bei Push und Pull die Zielangabe]] – gegen welchen Stand vorgespult wird
- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – dasselbe Prinzip mit `merge --ff-only`

## Quellen

- Git-Dokumentation: [git pull](https://git-scm.com/docs/git-pull)
- Git-Dokumentation: [pull.ff](https://git-scm.com/docs/git-config#Documentation/git-config.txt-pullff)
