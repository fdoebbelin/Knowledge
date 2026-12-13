---
id: 202612130914
title: Nushell
type: struktur
tags:
  - shell/nushell
created: 2026-12-13
---

Nushell arbeitet mit strukturierten Daten statt mit Text. Wer von bash oder PowerShell kommt, stolpert vor allem dort, wo beides aufeinandertrifft. Der Lesepfad beginnt bei den Daten, geht dann zu externen Programmen und endet mit virtuellen Umgebungen für Python.

## Daten und Text

- [[In Nushell ist PATH eine Liste]] – der Unterschied an einem alltäglichen Beispiel
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – die Falle bei regulären Ausdrücken

## Externe Programme

- [[Nushell-Befehle verdecken gleichnamige Programme]] – wann das `^` nötig ist
- [[Eine Closure ist in Nushell kein Text für externe Programme]] – wie man einem Programm den Inhalt der Pipeline übergibt

## Python-Umgebungen

- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – das passende Aktivierungsskript und wie man es wieder abnimmt
- [[uv run braucht keine aktivierte Umgebung]] – der Weg ohne Aktivierung, in jeder Shell gleich

Wie man Nushell und andere Werkzeuge auf einem unveränderlichen System einrichtet, steht unter [[Entwickeln auf Fedora Atomic]].
