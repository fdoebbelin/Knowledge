---
id: 202612221432
title: In einem Fork sind GitHub Actions zunächst ausgeschaltet
type: zettel
tags:
  - git/github
created: 2026-12-22
---

Forkt man ein Repository auf GitHub, kommen die Workflow-Dateien unter `.github/workflows/` mit. Ausgeführt werden sie im Fork aber nicht. Man muss Actions dort erst einschalten: im Browser den Reiter **Actions** öffnen und bestätigen.

Vorher passiert bei einem Push einfach nichts, ohne Fehlermeldung. Auch die CLI hilft nicht weiter: `gh workflow enable` schaltet einen einzelnen Workflow ein, nicht Actions für das ganze Repository. In einem beobachteten Fall fand der Befehl den Workflow gar nicht (`could not find any workflows named …`).

Ob es geklappt hat, zeigen:

```bash
gh workflow list --all   # kennt GitHub die Workflows?
gh run list              # ist etwas gelaufen?
```

Dabei auf das Ziel achten: In einem Klon mit `origin` und `upstream` kann `gh` das Original meinen statt des Forks.

## Wenn trotzdem nichts läuft

Ein Workflow startet nur bei den Ereignissen unter `on:`. Hört er auf Tags, muss der Tag auch auf GitHub angekommen sein. Mit `workflow_dispatch` unter `on:` lässt er sich zusätzlich von Hand starten.

## Verbindungen

- [[gh repo clone richtet bei Forks ein upstream-Remote ein]] – welches Repository `gh` meint und wie man es umstellt
- [[git push überträgt Tags nicht von selbst]] – ein zweiter Grund, warum ein Release-Workflow stumm bleibt

## Quellen

- GitHub-Dokumentation: [Events that trigger workflows](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows)
