---
id: 202611291543
title: Wer gepushte Commits umschreibt, muss den Push erzwingen
type: zettel
tags:
  - git
created: 2026-11-29
herkunft: 02-Tech/Git/Cheatsheet_ Branching mit Git.md
---

`git commit --amend`, ein Rebase oder ein `git reset` mit neuem Commit ändern keinen bestehenden Commit. Es entstehen **andere** Commits. Lag der alte schon auf dem Remote, ist der neue Stand kein Nachfolger davon, und Git lehnt den Push als `non-fast-forward` ab. Er geht nur erzwungen durch.

Dafür taugt `--force-with-lease` besser als `--force`:

```bash
git push --force-with-lease
```

`--force` überschreibt, was auch immer auf dem Remote liegt. `--force-with-lease` überschreibt nur, wenn der Branch dort noch auf dem Stand ist, den man selbst zuletzt gesehen hat. Hat inzwischen jemand gepusht, wird der Push mit `stale info` abgelehnt.

## Grenze des Schutzes

Als „zuletzt gesehen“ gilt der lokale Remote-Tracking-Branch. Ruft ein Editor oder ein Hintergrunddienst `git fetch` auf, rückt dieser weiter, ohne dass man die fremden Commits angeschaut hat. Der Schutz läuft dann ins Leere. Zusätzlich hilft `--force-if-includes`: Git prüft damit auch, ob die geholten Änderungen lokal eingearbeitet wurden.

## Besser vermeiden

Auf Branches, auf denen andere aufbauen, schreibt man die Historie nicht um, denn alle müssten ihre Arbeit von Hand nachziehen. Dort macht `git revert <commit>` eine Änderung durch einen neuen Commit rückgängig, ein normaler Push genügt.

## Verbindungen

- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]] – die Sperre, die hier bewusst umgangen wird
- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – Rebase ohne Zwang, solange die Commits nur lokal liegen
- [[Ein gepushtes Geheimnis muss man austauschen]] – warum auch ein erzwungener Push Veröffentlichtes nicht zurückholt
- [[git fetch lässt einen vorhandenen Tag auf dem alten Stand]] – dasselbe Problem bei Tags

## Quellen

- Git-Dokumentation: [git push, --force-with-lease](https://git-scm.com/docs/git-push#Documentation/git-push.txt---force-with-leaseltrefnamegt)
- Git-Dokumentation: [git revert](https://git-scm.com/docs/git-revert)
