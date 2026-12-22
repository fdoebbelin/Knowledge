---
id: 202612221208
title: VACUUM INTO sichert eine SQLite-Datenbank im laufenden Betrieb
type: zettel
tags:
  - datenbank/sqlite
created: 2026-12-22
---

Eine SQLite-Datenbank ist eine einzelne Datei, aber einfach kopieren sollte man sie im Betrieb nicht: Schreibt gerade jemand, kann die Kopie einen halben Stand enthalten, und im WAL-Modus fehlen Änderungen, die noch in der `-wal`-Datei stehen. `VACUUM INTO` schreibt dagegen einen in sich stimmigen Stand in eine neue Datei:

```bash
sqlite3 app.db "VACUUM INTO 'sicherung-2026-12-22.db'"
sqlite3 sicherung-2026-12-22.db "PRAGMA integrity_check"      # ok
sqlite3 sicherung-2026-12-22.db "PRAGMA foreign_key_check"    # keine Ausgabe
```

Die Kopie ist zugleich aufgeräumt: Gelöschte Inhalte sind nicht mehr enthalten. Der Befehl ist gewöhnliches SQL. Fehlt auf dem Server das Programm `sqlite3`, kann ihn auch ein kleines Skript in PHP oder Python ausführen.

Die Zieldatei darf noch nicht existieren, sonst bricht der Befehl mit `output file already exists` ab. Ein Datum im Namen löst das und schützt ältere Sicherungen.

## Was zu einem Backup noch gehört

- **Erst sichern und prüfen, dann alte Kopien löschen.** Sonst räumt ein Skript, dessen Sicherung seit Wochen scheitert, nach und nach alle guten Stände weg.
- **Eine Kopie woanders aufbewahren** und nach der Übertragung noch einmal prüfen.
- **Rechte einschränken** und die Dateien außerhalb des Web-Ordners ablegen. In der Sicherung steht alles, was in der Datenbank steht.
- **Das Zurückspielen einmal ausprobieren.**

Das Anlegen der Kopie, `integrity_check` und die Fehlermeldung sind mit SQLite 3.53.4 getestet (2026-12-22).

## Verbindungen

- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – dieselbe Reihenfolge beim Verschieben von Dateien
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – mit einem solchen Timer läuft auch ein Backup täglich
- [[Von den Journalmodi merkt sich eine SQLite-Datei nur WAL]] – in welchem Modus die Kopie ankommt
- [[SQLite]] – Strukturzettel zu diesem Thema

## Quellen

- SQLite-Dokumentation: [VACUUM](https://sqlite.org/lang_vacuum.html)
- Eigener Test, 2026-12-22
