---
id: 202612241301
title: SQLite vor Version 3.32 erlaubt höchstens 999 Platzhalter je Abfrage
type: zettel
tags:
  - datenbank/sqlite
created: 2026-12-24
---

Wer viele Zeilen auf einmal einfügt, baut oft eine Abfrage mit einem Block von Zeilen: `INSERT … VALUES (?, ?, ?), (?, ?, ?), …`. Jeder Wert ist ein Platzhalter, und SQLite begrenzt ihre Zahl je Abfrage:

- **Vor 3.32.0** liegt die Grenze bei **999**.
- **Ab 3.32.0** liegt sie im Standard bei 32 766. Distributionen bauen SQLite teils mit einer höheren Grenze, Fedora mit 250 000.

Wird die Grenze überschritten, scheitert die Abfrage, in PHP etwa mit:

```text
SQLSTATE[HY000]: General error: 1 too many SQL variables
```

## Warum das erst auf dem Server auffällt

Auf dem Entwicklungsrechner ist SQLite meist neu, und die Grenze wird nie erreicht. Shared Hosting hat oft deutlich ältere Bibliotheken, im beobachteten Fall SQLite 3.30.1 im PHP eines Webhosters. Ein Import mit festen 200 Zeilen je Block kommt schon bei fünf Spalten auf 1000 Platzhalter und scheitert dort.

## Abhilfe

Die Blockgröße aus der Spaltenzahl berechnen:

```php
$chunkSize = max(1, min(200, intdiv(999, max(1, count($columns)))));
```

Vor dem Deployment die SQLite-Version des Servers prüfen (`SELECT sqlite_version();`). Alten Versionen fehlen auch `ALTER TABLE … DROP COLUMN` und `RETURNING`, beide gibt es erst ab 3.35.

Nachgestellt mit Python und SQLite 3.55, die Grenze per `setlimit` auf 999 gesetzt: 333 Zeilen mit je 3 Werten (999 Platzhalter) gingen, 334 Zeilen (1002) brachen mit „too many SQL variables“ ab. Ohne gesetzte Grenze meldete Fedoras Build 250 000.

## Verbindungen

- [[SQLite liefert Dezimalspalten als Gleitkommazahl zurück]] – noch ein Unterschied, der beim Wechsel zu SQLite still auftritt
- [[SQLite im WAL-Modus gehört nicht auf ein Netzlaufwerk]] – was man auf gemietetem Webspace außerdem prüft

## Quellen

- SQLite-Dokumentation: [Limits In SQLite](https://www.sqlite.org/limits.html), Abschnitt „Maximum Number Of Host Parameters In A Single SQL Statement“
