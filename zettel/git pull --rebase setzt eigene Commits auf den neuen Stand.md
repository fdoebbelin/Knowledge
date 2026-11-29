---
id: 202611291541
title: git pull --rebase setzt eigene Commits auf den neuen Stand
type: zettel
tags:
  - git
created: 2026-11-29
herkunft:
  - 02-Tech/Git/Git-Workflow Atlassian Git Tutorial.md
  - 02-Tech/Git/Cheatsheet_ Branching mit Git.md
---

`git pull` holt den Stand des Remotes und führt ihn mit dem eigenen zusammen. Mit `--rebase` nimmt Git die eigenen, noch nicht gepushten Commits kurz beiseite, übernimmt den neuen Stand und spielt sie **einen nach dem anderen** darauf wieder ein. Es entsteht kein Merge-Commit, die Historie bleibt linear.

```bash
git pull --rebase origin main
```

Die wieder eingespielten Commits sind neue Commits mit neuer Prüfsumme. Solange sie niemand sonst hat, stört das nicht.

## Konflikte

Weil Git die Commits einzeln anwendet, hält es bei dem Commit an, der einen Konflikt auslöst. `git status` zeigt die betroffenen Dateien. Nach dem Bearbeiten:

```bash
git add <datei>
git rebase --continue
```

| Befehl | Wirkung |
|---|---|
| `git rebase --continue` | nach der Konfliktlösung weitermachen |
| `git rebase --skip` | den auslösenden Commit auslassen |
| `git rebase --abort` | alles zurück auf den Stand vor dem Rebase |

Vorsicht bei den Seitenbezeichnungen: Während eines Rebase meint `ours` die Basis, auf die aufgesetzt wird, also hier den Stand des Remotes. `theirs` ist der eigene Commit. Gegenüber einem Merge sind die Seiten vertauscht.

## Verbindungen

- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]] – der übliche Anlass
- [[Mit pull.ff only spult git pull nur vor]] – die Voreinstellung, die den Rebase zur bewussten Entscheidung macht
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – was beim Rebase schon veröffentlichter Commits folgt

## Quellen

- [[Atlassian – Git-Workflows im Vergleich]]
- Git-Dokumentation: [git pull](https://git-scm.com/docs/git-pull)
- Git-Dokumentation: [git rebase](https://git-scm.com/docs/git-rebase)
