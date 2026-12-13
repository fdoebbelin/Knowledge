---
id: 202612132145
title: Terminfo-Einträge lassen sich ohne Root-Rechte installieren
type: zettel
tags:
  - shell
created: 2026-12-13
---

Programme wie Editoren oder `less` müssen wissen, was ein Terminal kann: Farben, Cursor bewegen, Bildschirm löschen. Sie lesen das in der **Terminfo**-Datenbank nach. Der Schlüssel ist der Name in der Variablen `TERM`.

Neue Terminalprogramme bringen oft einen eigenen Namen mit, den das System noch nicht kennt. Dann kommt eine Meldung wie `unknown terminal`.

Der fehlende Eintrag muss nicht ins System. `tic` übersetzt eine Terminfo-Quelldatei und legt das Ergebnis ohne Root-Rechte unter `~/.terminfo` ab, wo Programme ebenfalls nachsehen:

```bash
tic -x <name>.terminfo     # installieren
infocmp <name>             # prüfen: gefunden, und in welcher Datei?
```

Auf Systemen mit schreibgeschütztem `/usr` ist das der einfachste Weg.

## Falle: zwei Datenbanken

Homebrew bringt ein eigenes ncurses samt eigener Terminfo-Datenbank mit. Ein Eintrag kann deshalb für die Programme aus Homebrew vorhanden sein und für die des Systems fehlen. Beobachtet wurde genau das: `infocmp` aus Homebrew fand den Eintrag, `/usr/bin/infocmp` nicht.

Beim Prüfen also den vollen Pfad angeben:

```bash
/usr/bin/infocmp <name>
```

Getestet auf Fedora Sway Atomic 44.

## Verbindungen

- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – warum solche Ergänzungen ins Home gehören
- [[Ein Host-Programm kann ein Terminal aus der Flatpak-Sandbox nicht benennen]] – ein weiterer Grund, warum ein neues Terminalprogramm Meldungen auslöst

## Quellen

- Handbuchseiten `tic(1)`, `infocmp(1)` und `terminfo(5)`
- Eigener Test, 2026-12-13
