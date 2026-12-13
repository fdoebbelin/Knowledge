---
id: 202612130949
title: git fetch kann einen Branch aktualisieren, ohne dorthin zu wechseln
type: zettel
tags:
  - git
created: 2026-12-13
---

Um den lokalen `main` auf den Stand des Remotes zu bringen, wechselt man üblicherweise dorthin, pullt und wechselt zurück. Dabei ändern sich zweimal die Dateien im Arbeitsverzeichnis. Das stört, wenn sie gerade in einem Editor offen sind. Es geht auch in einem Schritt, während man auf einem anderen Branch bleibt:

```bash
git fetch origin main:main
```

Links vom Doppelpunkt steht der Branch auf dem Remote, rechts der lokale, der seinen Stand übernehmen soll.

## Eingebaute Sicherungen

Git verschiebt den lokalen Branch nur, wenn das ein reines Vorspulen ist. Hat er eigene Commits, lehnt es ab:

```text
! [rejected] main -> main  (non-fast-forward)
```

Bei einem Branch, den man nie selbst bearbeiten will, ist das ein nützlicher Hinweis auf einen versehentlichen Commit.

Auch der gerade ausgecheckte Branch lässt sich so nicht aktualisieren:

```text
fatal: refusing to fetch into branch 'refs/heads/main' checked out at '…'
```

Dafür ist `git pull` da. Ein Pluszeichen davor (`+main:main`) hebt die erste Sperre auf und verwirft eigene Commits im Zielbranch.

Geprüft mit Git 2.56.

## Verbindungen

- [[Mit pull.ff only spult git pull nur vor]] – dieselbe Vorsicht beim Pull
- [[git status fragt das Remote nicht]] – was `git fetch` sonst aktualisiert
- [[Ein eigener Branch trennt die eigene Arbeit vom fremden Stand]] – der typische Einsatz

## Quellen

- Git-Dokumentation: [git fetch](https://git-scm.com/docs/git-fetch)
