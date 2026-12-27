---
id: 202612270725
title: Git-Worktrees geben jedem Agenten ein eigenes Arbeitsverzeichnis
type: zettel
tags:
  - git
  - ki/agenten
created: 2026-12-27
---

Arbeiten zwei Coding-Agenten im selben Ordner, ändern sie sich gegenseitig die Dateien, und ein Branchwechsel des einen trifft auch den anderen. Ein **Worktree** löst das: ein weiterer Ordner mit eigenem Branch, der zum selben Repository gehört.

```bash
git worktree add -b agent-a ../projekt-agent-a
git worktree add -b agent-b ../projekt-agent-b
git worktree list
```

Commits, Branches und Remotes sind gemeinsam. Was in einem Ordner committet ist, sehen die anderen sofort, ohne Push und Pull. Getrennt sind nur die Dateien und der ausgecheckte Branch.

Was man wissen muss:

- **Ein Branch, ein Ordner.** Git weigert sich, denselben Branch in zwei Worktrees auszuchecken.
- **Ignorierte Dateien fehlen.** Ein neuer Worktree enthält nur, was in Git liegt. Eine `.env` oder installierte Abhängigkeiten muss man dort neu anlegen.
- **Konflikte bleiben möglich.** Sie entstehen nicht mehr beim Arbeiten, sondern erst beim Zusammenführen.

`git worktree remove ../projekt-agent-a` räumt auf. Liegen dort noch uncommittete Änderungen, lehnt Git das ab. Der Branch bleibt in jedem Fall erhalten.

Ein Worktree trennt nur Arbeitsstände. Er hindert einen Agenten nicht daran, außerhalb seines Ordners zu schreiben.

Geprüft mit Git 2.56.

## Verbindungen

- [[git merge-tree zeigt Konflikte, bevor man zusammenführt]] – prüfen, ob sich die Branches der Agenten vertragen
- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – die Grenze, die ein Worktree nicht zieht
- [[Ein Terminal-Multiplexer lässt Programme weiterlaufen, wenn das Fenster zugeht]] – mehrere Agenten nebeneinander im Blick behalten

## Quellen

- Git-Dokumentation: [git worktree](https://git-scm.com/docs/git-worktree)
- Eigener Test, 2026-12-27
