---
id: 202612221206
title: SQLite im WAL-Modus gehört nicht auf ein Netzlaufwerk
type: zettel
tags:
  - datenbank/sqlite
created: 2026-12-22
---

Im WAL-Modus schreibt SQLite Änderungen zuerst in eine zweite Datei (`-wal`) statt direkt in die Datenbank. Lesen und Schreiben behindern sich dadurch kaum, deshalb stellen viele Anwendungen diesen Modus ein. Er hat aber eine Voraussetzung: Alle beteiligten Prozesse teilen sich einen kleinen Speicherbereich und müssen dafür **auf demselben Rechner** laufen. Auf einem Netzlaufwerk funktioniert WAL laut Dokumentation nicht.

Das betrifft auch gemieteten Webspace. Dort liegt der Speicher oft auf NFS, und Webserver und SSH-Zugang sind zwei verschiedene Rechner. Der Ordner sieht trotzdem aus wie jeder andere. Den Dateisystemtyp zeigt:

```bash
stat -f -c '%T' ordner/     # z. B. nfs
```

## Welcher Modus stattdessen

Ohne WAL arbeitet SQLite mit einer Journaldatei. Die Modi unterscheiden sich darin, was nach jeder Transaktion mit ihr geschieht: `delete` löscht sie, `truncate` leert sie, `persist` überschreibt nur den Kopf.

In einem eigenen Test auf einem Webspace mit NFS schrieben Webserver und SSH-Server gleichzeitig in eine Wegwerf-Datenbank:

| Modus | Schreibvorgänge | Fehler |
|---|---|---|
| `delete` | 2000 | 3 × `disk I/O error` |
| `truncate` | 1600 | 0 |
| `persist` | 1600 | 0 |

Schrieb nur einer der beiden Rechner, lief auch `delete` fehlerfrei. Ein Test von einer Seite allein hätte das Problem also nicht gezeigt. Die Ursache der Fehler ist nicht geklärt, und das Ergebnis gilt nur für diesen einen Anbieter (SQLite 3.30, Dezember 2026). Auf fremdem Speicher sollte man selbst messen. Bei vielen gleichzeitigen Schreibzugriffen ist ein Datenbankserver die bessere Wahl.

## Verbindungen

- [[Von den Journalmodi merkt sich eine SQLite-Datei nur WAL]] – warum der Ersatzmodus in die Konfiguration der Anwendung gehört
- [[VACUUM INTO sichert eine SQLite-Datenbank im laufenden Betrieb]] – die Datenbank sichern, während sie benutzt wird
- [[SQLite]] – Strukturzettel zu diesem Thema

## Quellen

- SQLite-Dokumentation: [Write-Ahead Logging](https://sqlite.org/wal.html)
- SQLite-Dokumentation: [PRAGMA journal_mode](https://sqlite.org/pragma.html#pragma_journal_mode)
- Eigener Test, 2026-12-21
