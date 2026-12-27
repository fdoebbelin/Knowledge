---
id: 202612270741
title: Ein geprüfter Branch kann sich bis zum Merge noch ändern
type: zettel
tags:
  - git
  - ki/agenten
created: 2026-12-27
---

Ein Pull-Request ist kein fester Stand, sondern zeigt auf einen **Branch**. Schiebt jemand nach der Prüfung einen weiteren Commit nach, führt der Merge auch diesen zusammen, obwohl ihn niemand gesehen hat.

Mit Coding-Agenten kommt das leicht vor, weil sie nach dem Öffnen des Pull-Requests oft weiterarbeiten. Beobachtet wurde genau das: Nach der Prüfung kam ein Commit mit korrigierten Links hinzu. Er war harmlos und fiel nur auf, weil vor dem Merge noch einmal ein `git fetch` lief.

## Vorgehen

1. Beim Prüfen den Commit notieren: `git rev-parse origin/arbeit`
2. Direkt vor dem Merge noch einmal holen und nur das Neue ansehen:

```bash
git fetch
git log --oneline <geprüfter-commit>..origin/arbeit
git diff <geprüfter-commit>..origin/arbeit
```

3. Beim Merge den geprüften Commit angeben. Steht der Branch inzwischen woanders, wird nicht zusammengeführt:

```bash
gh pr merge <nummer> --merge --match-head-commit <geprüfter-commit>
```

Schritt 3 folgt der Hilfe von `gh` und ist nicht selbst ausprobiert.

## Verbindungen

- [[Drei Punkte in git diff zeigen nur, was der Branch geändert hat]] – die passende Ansicht für die erste Prüfung
- [[Je weniger umkehrbar eine Aktion ist, desto eher braucht ein Agent eine Freigabe]] – eine Freigabe gilt nur für das, was man gesehen hat
- [[Mit Coding-Agenten verschiebt sich Entwicklerarbeit vom Schreiben zum Vorgeben und Prüfen]] – warum das Prüfen mehr Gewicht bekommt

## Quellen

- GitHub CLI: [gh pr merge](https://cli.github.com/manual/gh_pr_merge)
- Eigene Beobachtung, November 2026
