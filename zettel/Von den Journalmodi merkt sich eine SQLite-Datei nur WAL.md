---
id: 202612221207
title: Von den Journalmodi merkt sich eine SQLite-Datei nur WAL
type: zettel
tags:
  - datenbank/sqlite
created: 2026-12-22
---

`PRAGMA journal_mode` sieht aus wie eine Einstellung der Datenbank. Dauerhaft in der Datei gespeichert wird aber nur `wal`. Die Modi `truncate` und `persist` gelten nur für die Verbindung, die sie gesetzt hat. Die nächste Verbindung beginnt wieder mit `delete`:

```bash
sqlite3 a.db "PRAGMA journal_mode=truncate; CREATE TABLE t(x);"   # truncate
sqlite3 a.db "PRAGMA journal_mode;"                               # delete

sqlite3 b.db "PRAGMA journal_mode=wal; CREATE TABLE t(x);"        # wal
sqlite3 b.db "PRAGMA journal_mode;"                               # wal
```

Daraus folgt zweierlei:

- **Einen anderen Modus als WAL setzt die Anwendung bei jeder Verbindung.** Er gehört also in ihre Konfiguration. Einmal von Hand gesetzt, wirkt er nicht. Auch jedes Skript und jedes Werkzeug, das dieselbe Datei öffnet, muss ihn selbst setzen.
- **WAL wird man nicht los, indem man die Einstellung weglässt.** Eine Datei, die einmal umgestellt wurde, bleibt im WAL-Modus, auch nach dem Kopieren auf einen anderen Rechner. Zurück geht es ausdrücklich mit `PRAGMA journal_mode=delete`.

Eine mit `VACUUM INTO` erzeugte Kopie einer WAL-Datenbank meldete im Test `delete`. Der Modus wandert dort nicht mit.

Getestet mit SQLite 3.53.4 am 2026-12-22.

## Verbindungen

- [[SQLite im WAL-Modus gehört nicht auf ein Netzlaufwerk]] – der Fall, in dem man den Modus wechseln muss
- [[VACUUM INTO sichert eine SQLite-Datenbank im laufenden Betrieb]] – woher die Kopie im Test stammt
- [[SQLite]] – Strukturzettel zu diesem Thema

## Quellen

- SQLite-Dokumentation: [Write-Ahead Logging](https://sqlite.org/wal.html), Abschnitt zur Dauerhaftigkeit des WAL-Modus
- Eigener Test, 2026-12-22
