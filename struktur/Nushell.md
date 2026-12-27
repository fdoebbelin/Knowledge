---
id: 202612130914
title: Nushell
type: struktur
tags:
  - shell/nushell
created: 2026-12-13
---

Nushell arbeitet mit strukturierten Daten statt mit Text. Wer von bash oder PowerShell kommt, stolpert vor allem dort, wo beides aufeinandertrifft. Der Lesepfad beginnt bei den Daten, geht dann zu externen Programmen und endet mit Umgebungen, die zu einem Projekt gehören.

## Daten und Text

- [[In Nushell ist PATH eine Liste]] – der Unterschied an einem alltäglichen Beispiel
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – die Falle bei regulären Ausdrücken
- [[Eine mut-Variable behält in Nushell den Typ ihres Startwerts]] – warum eine Zuweisung schon vor dem Start abgelehnt wird
- [[Eine Closure kann in Nushell keine mut-Variable benutzen]] – summieren und sammeln ohne veränderliche Variable

## Externe Programme

- [[Nushell-Befehle verdecken gleichnamige Programme]] – wann das `^` nötig ist
- [[Eine Closure ist in Nushell kein Text für externe Programme]] – wie man einem Programm den Inhalt der Pipeline übergibt
- [[Nushell-Funktionen reichen Flags nur mit def --wrapped weiter]] – eigene Hilfsfunktionen um ein Programm herum
- [[complete liefert in Nushell auch bei Fehlern Ausgabe und Exit-Code]] – mit einem Fehlschlag umgehen, ohne dass das Skript abbricht
- [[In Nushell startet job spawn ein Programm im Hintergrund, nicht das Und-Zeichen]] – die Entsprechung zu `&` in Bash und ihre Grenze
- [[Nushell führt die Skripte aus profile.d nicht aus]] – warum Variablen fehlen können, die in Bash gesetzt sind
- [[Ein Fehler in env.nu lässt alle folgenden Zeilen aus]] – warum nach einem Fehler beim Start auf einmal Programme fehlen
- [[Eine Ergänzung in einer Konfigurationsdatei steht zwischen Markern, damit ein zweiter Lauf nichts verdoppelt]] – Einrichtungsskripte, die man beliebig oft laufen lassen kann

## Befehle wiederfinden

- [[Nushell merkt sich Verzeichnis und Zeit nur in der SQLite-History]] – später nachsehen, wo und wann ein Befehl lief

## Projektumgebungen

- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – das passende Aktivierungsskript und wie man es wieder abnimmt
- [[uv run braucht keine aktivierte Umgebung]] – der Weg ohne Aktivierung, in jeder Shell gleich
- [[Mit pixi run nu öffnet sich Nushell in der Pixi-Umgebung]] – dasselbe für Conda-Pakete

## Auf Ereignisse reagieren

- [[Nushell-Hooks reagieren auf Verzeichniswechsel und Prompt]] – eigenen Code beim Betreten eines Ordners ausführen

Was für jede Shell gilt, steht unter [[Shell und Terminal]]. Wie man Nushell und andere Werkzeuge auf einem unveränderlichen System einrichtet, steht unter [[Entwickeln auf Fedora Atomic]].
