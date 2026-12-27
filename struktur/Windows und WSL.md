---
id: 202612130910
title: Windows und WSL
type: struktur
tags:
  - windows
  - windows/wsl
created: 2026-12-13
---

Arbeiten unter Windows, mit und ohne das Linux-Subsystem (WSL 2). Fast alle Überraschungen mit WSL kommen von der Grenze zwischen den beiden Dateisystemen, deshalb steht sie am Anfang. Die übrigen Abschnitte lassen sich unabhängig davon lesen.

## Zwei Dateisysteme

- [[Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen]] – wo ein Projekt liegen sollte und wie viel Zeit der Weg über die Grenze kostet
- [[Unter WSL funktioniert Dateiüberwachung nur auf der Seite, auf der die Dateien liegen]] – warum automatisches Neuladen manchmal stumm ausfällt

## Ordner unter Windows

- [[Eine Junction gibt einem lokalen Ordner einen zweiten Namen]] – ein Verweis auf einen Ordner, der aber nicht bis nach WSL reicht
- [[Unter Windows versteckt git init nur den Ordner .git]] – versteckt ist unter Windows ein Attribut, kein Punkt im Namen
- [[Bei Scoop zeigt der Ordner current auf die installierte Version]] – ein Programmpfad, der Updates übersteht

## Darstellung

- [[Eine Schriftart muss dort installiert sein, wo das Terminal läuft]] – warum die Schrift für WSL unter Windows installiert wird

## Benutzer und Rechte

- [[wsl -u root öffnet eine Distribution ohne Passwort]] – ein vergessenes Passwort zurücksetzen, und was das Linux-Passwort schützt

## PowerShell

- [[In PowerShell bindet das Komma stärker als das Pluszeichen]] – warum eine Liste ein Element zu viel hat
- [[PowerShell behandelt typografische Anführungszeichen wie gerade]] – warum deutsche Texte ein Skript zerbrechen

## Claude Code

- [[Unter Windows gibt es die Sandbox von Claude Code nur in WSL 2]] – was der Wechsel nach WSL bringt und was er kostet
