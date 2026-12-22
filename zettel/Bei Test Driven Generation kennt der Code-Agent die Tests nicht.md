---
id: 202612221214
title: Bei Test Driven Generation kennt der Code-Agent die Tests nicht
type: zettel
tags:
  - ki/agenten
  - programmieren
created: 2026-12-22
---

Lässt man einen Coding-Agenten arbeiten, bis alle Tests grün sind, optimiert er auf die Tests. Im schlechtesten Fall entsteht Code, der genau die geprüften Beispiele beherrscht und sonst nichts. **Test Driven Generation** (TDG), wie Marcel Spehr sie in „Own Your Code“ beschreibt, trennt deshalb die Rollen:

1. Der **Mensch** beschreibt das gewünschte Verhalten in einem Fachvertrag.
2. Ein **Test-Agent** schreibt daraus die Tests. Der Mensch prüft sie.
3. Ein **zweiter Agent** schreibt den Code, ohne die Tests zu kennen. Er hat nur den Vertrag.
4. Der **Mensch** liest die Änderungen, führt die Tests aus und entscheidet über den Commit.

Test und Code sind damit zwei unabhängige Auslegungen desselben Vertrags. Widersprechen sie sich, ist eine davon falsch oder der Vertrag unklar. Beides will man wissen.

## Die Trennung muss technisch halten

Eine Bitte im Prompt genügt nicht. Kann der Code-Agent die Dateien lesen, über eine Suche finden oder per Shell ausgeben, ist die Trennung dahin. Ein Leseverbot für einen Ordner reicht nur, wenn es auch für diese Umwege gilt. Sicherer ist ein Arbeitsverzeichnis, in dem die Tests nicht liegen.

Der Ablauf stammt aus der Auswertung des Buchs für einen Kurs. Wie gut er sich im Alltag bewährt und ob sich die Sperre in einem bestimmten Werkzeug zuverlässig einrichten lässt, ist hier nicht erprobt (Stand Dezember 2026).

## Verbindungen

- [[Mit Coding-Agenten verschiebt sich Entwicklerarbeit vom Schreiben zum Vorgeben und Prüfen]] – TDG macht daraus einen festen Ablauf
- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – hier gehört auch das Lesen der Tests zu den entzogenen Rechten
- [[Ein Agent meldet Erfolg erst nach geprüftem Ergebnis]] – warum „alle Tests grün“ allein nicht genügt
- [[Vibe Coding übernimmt KI-Code, ohne ihn zu prüfen]] – das Gegenstück
- [[Künstliche Intelligenz]] – Strukturzettel zu diesem Thema

## Quellen

- Marcel Spehr: *Own Your Code. Produktiv mit KI entwickeln, ohne die Kontrolle zu verlieren*, ISBN 978-3-446-48863-2
