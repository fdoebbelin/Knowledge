---
id: 202612221222
title: SQLite
type: struktur
tags:
  - datenbank/sqlite
created: 2026-12-22
---

SQLite speichert eine ganze Datenbank in einer Datei und braucht keinen Server. Das macht vieles einfach, verlagert aber Fragen, die sonst der Datenbankserver klärt, zum Dateisystem: Wo darf die Datei liegen, und wie kopiert man sie, während jemand schreibt?

## Gleichzeitig lesen und schreiben

- [[SQLite im WAL-Modus gehört nicht auf ein Netzlaufwerk]] – was der beliebte WAL-Modus voraussetzt und was man auf gemietetem Speicher stattdessen nimmt
- [[Von den Journalmodi merkt sich eine SQLite-Datei nur WAL]] – warum die anderen Modi bei jeder Verbindung neu gesetzt werden

## Sichern

- [[VACUUM INTO sichert eine SQLite-Datenbank im laufenden Betrieb]] – eine stimmige Kopie, ohne die Anwendung anzuhalten

## Umstieg von MySQL

- [[SQLite liefert Dezimalspalten als Gleitkommazahl zurück]] – warum aus 28.90 still 28.9 wird
- [[SQLite vor Version 3.32 erlaubt höchstens 999 Platzhalter je Abfrage]] – warum ein Import erst auf dem Server mit alter Bibliothek scheitert
