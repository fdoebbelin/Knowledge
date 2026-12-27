---
id: 202612270740
title: Drei Punkte in git diff zeigen nur, was der Branch geändert hat
type: zettel
tags:
  - git
created: 2026-12-27
---

Wer einen Branch prüfen will, vergleicht ihn mit `main`. Ist `main` seit der Abzweigung weitergegangen, macht die Zahl der Punkte einen großen Unterschied:

```bash
git diff main..arbeit      # die beiden Endstände gegeneinander
git diff main...arbeit     # der Branch gegen den Punkt, an dem er abzweigte
```

Im Test bekam nach der Abzweigung `main` eine Datei `m` und der Branch eine Datei `x`:

| Vergleich | Anzeige |
|---|---|
| `main..arbeit` | `x` hinzugefügt, `m` **entfernt** |
| `main...arbeit` | `x` hinzugefügt |

Mit zwei Punkten sieht es also aus, als hätte der Branch `m` gelöscht. Dabei kennt er die Datei nur noch nicht. Zum Prüfen sind drei Punkte richtig. So vergleicht auch GitHub in einem Pull-Request.

## Bei git log ist es anders

Dort wählen die Punkte **Commits** aus:

- `git log main..arbeit`: Commits, die nur der Branch hat. Das ist hier die passende Form.
- `git log main...arbeit`: Commits, die nur eine der beiden Seiten hat, also auch die neuen von `main`.

**Merkregel:** `log` mit zwei, `diff` mit drei Punkten.

Getestet mit Git 2.56.

## Verbindungen

- [[Ein geprüfter Branch kann sich bis zum Merge noch ändern]] – warum man den Vergleich kurz vor dem Merge wiederholt
- [[git merge-tree zeigt Konflikte, bevor man zusammenführt]] – der nächste Prüfschritt: Passt der Branch noch zu `main`?
- [[git status fragt das Remote nicht]] – vor dem Vergleich mit `origin/…` erst holen

## Quellen

- Git-Dokumentation: [git diff](https://git-scm.com/docs/git-diff) und [gitrevisions](https://git-scm.com/docs/gitrevisions)
- Eigener Test, 2026-12-27
