---
id: 202611291547
title: Ein Git-Workflow legt fest, wie ein Team Änderungen zusammenführt
type: zettel
tags:
  - git
created: 2026-11-29
herkunft: 02-Tech/Git/Git-Workflow Atlassian Git Tutorial.md
---

Git schreibt nicht vor, wie ein Team zusammenarbeitet. Ein **Workflow** ist die Verabredung darüber: welche Branches und Repositorys es gibt und auf welchem Weg eine Änderung in den gemeinsamen Stand kommt. Wichtiger als die Wahl selbst ist, dass alle gleich arbeiten.

| Workflow | Prinzip |
|---|---|
| zentralisiert | ein gemeinsames Repository, alle arbeiten auf `main` |
| Feature-Branch | jede Funktion entsteht in einem eigenen Branch, `main` nimmt nur Fertiges auf |
| Git-flow | feste Rollen: `master` für Auslieferbares, `develop` zum Zusammenführen, dazu Feature-, Release- und Hotfix-Branches |
| Forking | alle haben ein eigenes Repository auf dem Server und eines auf dem Rechner |

Der zentralisierte Ablauf ähnelt Subversion und passt zu kleinen Teams und Umsteigern. Feature-Branches erleichtern es, Änderungen vor der Übernahme zu besprechen und zu testen. Git-flow ist um Releases herum gebaut. Sein Autor Vincent Driessen, der es 2010 veröffentlichte, riet 2020 Teams mit Continuous Delivery zu einem einfacheren Ablauf wie GitHub Flow.

## Auswahl

- Trägt der Ablauf bei wachsendem Team?
- Lassen sich Fehler leicht rückgängig machen?
- Wie viel zusätzliches Nachdenken verlangt er im Alltag?
- Passt er dazu, wie oft ausgeliefert wird?

In jedem Fall helfen **kurzlebige Branches**: Je länger ein Branch getrennt bleibt, desto eher gibt es Konflikte beim Zusammenführen.

## Verbindungen

- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – hält im zentralisierten Ablauf die Historie linear
- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – Alltagsaufgabe im Forking-Ablauf
- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – das gemeinsame Repository im einfachsten Fall

## Quellen

- [[Atlassian – Git-Workflows im Vergleich]]
- Vincent Driessen: [A successful Git branching model](https://nvie.com/posts/a-successful-git-branching-model/)
