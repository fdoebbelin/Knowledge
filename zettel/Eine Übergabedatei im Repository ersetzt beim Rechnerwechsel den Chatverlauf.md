---
id: 202612130955
title: Eine Übergabedatei im Repository ersetzt beim Rechnerwechsel den Chatverlauf
type: zettel
tags:
  - ki/agenten
  - git
created: 2026-12-13
---

Wer mit einem Coding-Agenten an mehreren Rechnern arbeitet, kann den Chatverlauf nicht einfach mitnehmen. Er muss es meist auch nicht. Es reicht, wenn der Agent vor dem Wechsel aufschreibt, was die nächste Sitzung wissen muss, und diese Datei mit dem Code ins Repository wandert:

1. Auf Rechner A: Übergabe schreiben lassen, committen, pushen.
2. Auf Rechner B: pullen, neue Sitzung starten, Übergabe lesen lassen.

Das hängt weder vom Pfad noch vom Betriebssystem ab. Die neue Sitzung beginnt außerdem mit einem kurzen, geordneten Stand statt mit einem langen Verlauf voller Umwege.

## Was hineingehört

- Ziel, in ein bis drei Sätzen für jemanden ohne Vorwissen
- der **eine** nächste Schritt, so konkret, dass man sofort anfangen kann
- Entscheidungen mit Begründung
- Sackgassen: was nicht funktioniert hat und warum
- was **nicht** in Git liegt: installierte Pakete, Umgebungsvariablen, laufende Dienste

Die Datei wird jedes Mal auf den aktuellen Stand gebracht, nicht fortgeschrieben. Den Verlauf bewahrt Git: `git log -p HANDOFF.md`.

## Lesen heißt prüfen

Eine Übergabe beschreibt einen vergangenen Zustand. Die neue Sitzung sollte sie deshalb mit der Wirklichkeit vergleichen, bevor sie loslegt: Stimmt der Branch? Gibt es neuere Commits? Existieren die genannten Dateien? Erst danach folgt der nächste Schritt, und erst nach einem Okay.

Zugangsdaten gehören nicht hinein, denn die Datei wird mit gepusht.

## Verbindungen

- [[Claude Code speichert Sitzungen nur lokal und löscht sie nach 30 Tagen]] – warum es die Datei braucht
- [[AGENTS.md ist das Projektgedächtnis eines Coding-Agenten]] – dort stehen dauerhafte Regeln, in der Übergabe der augenblickliche Stand
- [[Einen Skill mit Nebenwirkungen startet nur der Mensch]] – gilt für einen Skill, der die Übergabe auch committet und pusht
- [[Ein gepushtes Geheimnis muss man austauschen]] – warum keine Zugangsdaten hineindürfen

## Quellen

- Eigene Praxis, Oktober 2026
