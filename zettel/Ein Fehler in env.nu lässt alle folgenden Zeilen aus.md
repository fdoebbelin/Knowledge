---
id: 202612221355
title: Ein Fehler in env.nu lässt alle folgenden Zeilen aus
type: zettel
tags:
  - shell/nushell
created: 2026-12-22
---

Nushell führt `env.nu` beim Start von oben nach unten aus. Scheitert eine Zeile, bricht die Datei dort ab. Die Shell startet trotzdem und lädt auch `config.nu`, aber alles unterhalb der Fehlerstelle fehlt. Steht dort die Erweiterung von `PATH`, sind auf einmal Programme wie `cargo` unbekannt, obwohl an ihnen nichts kaputt ist.

| Art des Fehlers | Zeilen davor | Zeilen danach |
|---|---|---|
| zur Laufzeit, etwa eine fehlende Spalte | gelten | fehlen |
| schon beim Einlesen, etwa eine unbekannte Option | fehlen | fehlen |

Beim Einlesefehler wird keine einzige Zeile der Datei ausgeführt.

## Praktisch

- **Wichtiges zuerst:** `PATH` und Variablen wie `CARGO_HOME` stehen oben, Zierde wie der Prompt unten.
- **Die erste Fehlermeldung beim Start lesen.** Sie nennt Datei und Zeile. Das fehlende Programm ist nur die Folge.
- **Unsicheres absichern:** `try { … } catch { … }` fängt Laufzeitfehler ab, Einlesefehler nicht.

Ein typischer Auslöser ist ein Update von Nushell. Das Feld `$nu.home-path` heißt in neueren Versionen `$nu.home-dir`, und eine Zeile mit dem alten Namen endet mit `Cannot find column 'home-path'`. `$env.HOME` hängt unter Linux nicht von der Version ab. Welche Felder es gibt, zeigt `$nu | columns`.

Getestet mit Nushell 0.115.1 in einer interaktiven Shell. Mit `nu -c` und ausdrücklich angegebener `--env-config` endete Nushell bei beiden Fehlern ganz, ohne den Befehl auszuführen.

## Verbindungen

- [[In Nushell ist PATH eine Liste]] – die Zeile, deren Ausfall man am ehesten bemerkt
- [[Rust-Toolchains lassen sich je Container trennen]] – ein Block in `env.nu`, der vor den Prompt gehört
- [[Nushell-Befehle verdecken gleichnamige Programme]] – `uname -m` ist ein Beispiel für einen Fehler schon beim Einlesen
- [[Eine gültige Konfiguration kann trotzdem falsche Werte enthalten]] – auch dort startet das Programm, obwohl etwas nicht stimmt
- [[Eine Ergänzung in einer Konfigurationsdatei steht zwischen Markern, damit ein zweiter Lauf nichts verdoppelt]] – Zeilen in `env.nu` schreiben, ohne sie zu verdoppeln

## Quellen

- Eigener Test, 2026-12-22
