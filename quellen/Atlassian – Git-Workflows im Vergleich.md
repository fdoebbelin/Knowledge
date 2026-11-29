---
id: 202611291548
title: Atlassian – Git-Workflows im Vergleich
type: quelle
tags:
  - git
created: 2026-11-29
herkunft: 02-Tech/Git/Git-Workflow Atlassian Git Tutorial.md
autor: Atlassian
url: https://www.atlassian.com/de/git/tutorials/comparing-workflows
art: artikel
---

## Worum es geht

Ein Überblick über verbreitete Arbeitsabläufe mit Git in Teams. Am ausführlichsten wird der zentralisierte Ablauf behandelt, an einem Beispiel mit zwei Entwicklern. Feature-Branch-, Git-flow- und Forking-Ablauf werden nur kurz vorgestellt.

Grundlage ist die am 2025-07-30 gespeicherte Kopie der Seite. Am 2026-11-29 war die Adresse erreichbar, der Artikeltext ließ sich beim automatischen Abruf aber nicht lesen.

## Kernaussagen

- Den einen richtigen Workflow gibt es nicht; er soll zum Team und zu dessen Auslieferungsrhythmus passen.
- Bewertet wird, ob er mit dem Team wächst, ob sich Fehler leicht zurücknehmen lassen und wie viel zusätzliche Denkarbeit er verlangt.
- Im zentralisierten Ablauf gibt es ein gemeinsames Bare-Repository und außer `main` keine weiteren Branches.
- Wer beim Push abgewiesen wird, holt die fremden Commits und setzt die eigenen mit einem Rebase darauf.
- Branches sollen kurz leben.

## Daraus entstandene Zettel

- [[Ein Git-Workflow legt fest, wie ein Team Änderungen zusammenführt]]
- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]]
- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]]
- [[git pull --rebase setzt eigene Commits auf den neuen Stand]]
