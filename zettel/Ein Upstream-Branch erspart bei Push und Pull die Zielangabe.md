---
id: 202611291539
title: Ein Upstream-Branch erspart bei Push und Pull die Zielangabe
type: zettel
tags:
  - git
created: 2026-11-29
herkunft: 02-Tech/Git/Cheatsheet_ Branching mit Git.md
---

Ein lokaler Branch kann sich einen Branch auf einem Remote als **Upstream** merken. Dann wissen `git pull` und `git push` ohne weitere Angaben, wohin es geht, und Git kann sagen, wie viele Commits man voraus oder zurück ist.

Am einfachsten setzt man den Upstream beim ersten Push mit `-u` (lang `--set-upstream`):

```bash
git push -u origin develop
```

## Ansehen und ändern

```bash
git branch -vv                    # je Branch der Upstream und der Abstand dazu
git remote show origin            # Branches eines Remotes und ihre Zuordnung
git branch -u origin/main main    # Upstream nachträglich setzen
git branch --unset-upstream       # Zuordnung des aktuellen Branches lösen
```

Den Abstand berechnet Git aus dem zuletzt geholten Stand des Remotes. Aktuell ist er erst nach `git fetch`.

## Automatisch setzen

Wer neue Branches immer unter gleichem Namen auf das Remote bringt, kann sich das `-u` sparen:

```bash
git config --global push.autoSetupRemote true
```

Dann richtet ein einfaches `git push` den fehlenden Upstream selbst ein.

## Verbindungen

- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]] – was passiert, wenn der Upstream weiter ist
- [[Mit pull.ff only spult git pull nur vor]] – wie sich der Pull vom Upstream einschränken lässt
- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – ein Remote, auf das der Upstream zeigen kann

## Quellen

- Git-Dokumentation: [git branch](https://git-scm.com/docs/git-branch)
- Git-Dokumentation: [push.autoSetupRemote](https://git-scm.com/docs/git-config#Documentation/git-config.txt-pushautoSetupRemote)
