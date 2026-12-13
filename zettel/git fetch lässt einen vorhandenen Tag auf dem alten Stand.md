---
id: 202612131310
title: git fetch lässt einen vorhandenen Tag auf dem alten Stand
type: zettel
tags:
  - git
created: 2026-12-13
---

Ein Branch auf dem Remote bewegt sich, und `git fetch` zieht den Stand nach. Bei Tags ist das anders. Setzt jemand einen veröffentlichten Tag neu, behält jeder, der ihn schon hat, die alte Fassung. Ein gewöhnliches `git fetch` aktualisiert den Tag nicht und sagt auch nichts dazu.

Ausdrücklich nach den Tags gefragt, lehnt Git ab:

```bash
git fetch --tags
```

```text
! [rejected] v1 -> v1 (would clobber existing tag)
```

Erst mit `--force` kommt der neue Stand an:

```bash
git fetch --tags --force
```

Zwei Personen können also unter demselben Namen `v1` verschiedene Stände haben, ohne es zu merken. Einen veröffentlichten Tag verschiebt man deshalb besser nicht, sondern vergibt einen neuen, etwa `v1.1`.

Geprüft in Wegwerf-Repositories.

## Verbindungen

- [[Ein neu gesetzter Git-Tag lässt das alte Tag-Objekt zurück]] – was beim Neusetzen im eigenen Repository liegen bleibt
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – derselbe Rat bei Branches: Veröffentlichtes nicht umschreiben
- [[git status fragt das Remote nicht]] – noch eine Stelle, an der man unbemerkt einen alten Stand vor sich hat
- [[Git und Dateiablage]] – Strukturzettel zu diesem Thema

## Quellen

- Git-Dokumentation: [git-tag, On Re-tagging](https://git-scm.com/docs/git-tag#_on_re_tagging)
