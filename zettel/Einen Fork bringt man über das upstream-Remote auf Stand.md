---
id: 202611291544
title: Einen Fork bringt man über das upstream-Remote auf Stand
type: zettel
tags:
  - git
  - git/github
created: 2026-11-29
herkunft: 02-Tech/Git/Cheatsheet_ Branching mit Git.md
---

Ein Fork bekommt neue Commits des Ursprungs-Repositorys nicht von selbst. Im Klon des Forks zeigt `origin` auf den eigenen Fork. Das Ursprungs-Repository kommt als zweites Remote dazu, üblicherweise unter dem Namen `upstream`:

```bash
git remote add upstream https://github.com/ORIGINAL/projekt.git
```

Danach holt man dessen Stand, spult den eigenen Hauptbranch vor und lädt das Ergebnis in den Fork:

```bash
git fetch upstream
git switch main
git merge --ff-only upstream/main
git push origin main
```

Erst der letzte Befehl aktualisiert den Fork auf GitHub, die Schritte davor ändern nur den lokalen Klon.

`--ff-only` bricht ab, wenn der eigene `main` zusätzliche Commits hat. Dann ist zu entscheiden, ob man mergt oder die eigenen Commits neu aufsetzt. Wer eigene Arbeit in Branches legt und `main` unberührt lässt, kommt immer durch.

## Ohne Handarbeit

GitHub bietet auf der Seite des Forks „Sync fork“ an, die CLI den Befehl `gh repo sync KONTO/projekt -b main`. Bei Konflikten kann die CLI nicht synchronisieren. Ihre Option `--force` überschreibt dann den Zielbranch, eigene Commits dort gehen also aus dem Branch verloren.

## Verbindungen

- [[gh repo clone richtet bei Forks ein upstream-Remote ein]] – erspart das Anlegen des zweiten Remotes
- [[Mit pull.ff only spult git pull nur vor]] – was Vorspulen bedeutet
- [[Ein Git-Workflow legt fest, wie ein Team Änderungen zusammenführt]] – der Forking-Workflow baut auf solchen Forks auf
- [[Ein eigener Branch trennt die eigene Arbeit vom fremden Stand]] – kommt ohne eigenes Repository auf GitHub aus

## Quellen

- GitHub-Dokumentation: [Syncing a fork](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/syncing-a-fork)
