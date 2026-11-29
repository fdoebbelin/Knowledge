---
id: 202611291540
title: Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen
type: zettel
tags:
  - git
created: 2026-11-29
herkunft:
  - 02-Tech/Git/Git-Workflow Atlassian Git Tutorial.md
  - 02-Tech/Git/Cheatsheet_ Branching mit Git.md
---

Hat jemand anderes inzwischen auf denselben Branch gepusht, weist Git den eigenen Push zurück:

```text
 ! [rejected]        main -> main (fetch first)
error: failed to push some refs to '…'
```

Der Grund: Normalerweise darf ein Push den Branch auf dem Remote nur **vorspulen** (fast-forward). Der neue Stand muss alle Commits enthalten, die dort schon liegen. Würde Git den Push annehmen, fielen die fremden Commits aus dem Branch heraus. Die Ablehnung schützt also die Arbeit der anderen. Kennt Git den neueren Stand schon, steht statt `fetch first` der Hinweis `non-fast-forward` in der Meldung.

## Auflösen

Erst die fremden Commits holen und mit den eigenen zusammenführen, dann erneut pushen:

```bash
git pull --rebase
git push
```

Statt eines Rebase geht auch ein Merge (`git pull --no-rebase`), dann bekommt die Historie einen Merge-Commit. Einen erzwungenen Push braucht es hier nicht, er würde genau die fremden Commits verwerfen. Anders liegt der Fall nur, wenn man die Ablehnung selbst durch Umschreiben der eigenen Historie ausgelöst hat.

## Verbindungen

- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – der Weg ohne Merge-Commit
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – der Fall, in dem man selbst die Ursache ist
- [[Ein Upstream-Branch erspart bei Push und Pull die Zielangabe]] – warum die Befehle ohne Ziel auskommen

## Quellen

- [[Atlassian – Git-Workflows im Vergleich]]
- Git-Dokumentation: [git push, Note about fast-forwards](https://git-scm.com/docs/git-push#_note_about_fast_forwards)
