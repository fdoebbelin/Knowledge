---
id: 202611291852
title: git status fragt das Remote nicht
type: zettel
tags:
  - git
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/systemd-User-Timer für git fetch.md
---

`git status` zeigt, wie viele Commits der eigene Branch **vor oder hinter** seinem Upstream liegt. Dafür geht Git nicht ins Netz. Es vergleicht mit dem **Remote-Tracking-Branch**, etwa `origin/main`, also mit dem Stand, den man zuletzt geholt hat.

Meldet `git status`, der Branch sei aktuell, kann auf dem Server trotzdem längst Neues liegen. Gewissheit gibt erst ein Fetch:

```bash
git fetch
git status -sb                # ## main...origin/main [behind 3]
git log --oneline HEAD..@{u}  # welche Commits dazukämen
```

`git fetch` holt Objekte und aktualisiert die Remote-Tracking-Branches. Die eigenen Branches und die Dateien im Arbeitsverzeichnis ändert es in der üblichen Einstellung nicht. Mit `--prune` entfernt es außerdem die Tracking-Branches, die es auf dem Server nicht mehr gibt.

Auch `git maintenance` mit der Aufgabe `prefetch` holt im Hintergrund Objekte. Es legt die Stände aber unter `refs/prefetch/` ab und lässt `origin/…` absichtlich unverändert. An der Anzeige von `git status` ändert sich dadurch nichts. Ein späterer Fetch wird nur schneller.

## Verbindungen

- [[Ein Upstream-Branch erspart bei Push und Pull die Zielangabe]] – womit `git status` vergleicht
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – den Fetch automatisch erledigen lassen
- [[Nushell-Hooks reagieren auf Verzeichniswechsel und Prompt]] – beim Betreten eines Repositorys nachsehen lassen
- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]] – wo sich ein veralteter Stand bemerkbar macht

## Quellen

- Git-Dokumentation: [git status](https://git-scm.com/docs/git-status)
- Git-Dokumentation: [git fetch](https://git-scm.com/docs/git-fetch)
- Git-Dokumentation: [git maintenance](https://git-scm.com/docs/git-maintenance)
