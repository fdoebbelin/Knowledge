---
id: 202612221433
title: git push überträgt Tags nicht von selbst
type: zettel
tags:
  - git
created: 2026-12-22
---

Ein gewöhnliches `git push` überträgt Commits, aber keine Tags. Ein neuer Tag bleibt lokal, bis man ihn ausdrücklich mitschickt:

| Befehl | überträgt |
|---|---|
| `git push origin v1.2.0` | genau diesen Tag |
| `git push --follow-tags` | die Commits und die dazugehörigen **annotierten** Tags |
| `git push --tags` | alle lokalen Tags, auch vergessene |

Der Unterschied bei `--follow-tags` ist leicht zu übersehen: Ein einfacher Tag (`git tag v1.2.0`) bleibt liegen, nur ein annotierter (`git tag -a v1.2.0 -m "…"`) geht mit. Eine Meldung dazu gibt es nicht. Dauerhaft einschalten lässt es sich mit `git config push.followTags true`.

Was wirklich auf dem Server liegt, zeigt:

```bash
git ls-remote --tags origin
```

Wichtig ist das, wenn ein Tag etwas auslösen soll, etwa den Bau eines Releases. Kommt er nie an, startet auch nichts.

## Verbindungen

- [[git fetch lässt einen vorhandenen Tag auf dem alten Stand]] – die Gegenrichtung: Tags beim Holen
- [[Ein neu gesetzter Git-Tag lässt das alte Tag-Objekt zurück]] – was annotierte Tags von einfachen unterscheidet
- [[In einem Fork sind GitHub Actions zunächst ausgeschaltet]] – wenn der Tag da ist und trotzdem nichts läuft

## Quellen

- Git-Dokumentation: [git push](https://git-scm.com/docs/git-push)
- Eigener Test, 2026-12-22
