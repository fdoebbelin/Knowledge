---
id: 202611262030
title: Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern
type: zettel
aliases:
  - grep -m1 am Ende einer Pipe lässt curl abbrechen
tags:
  - shell
created: 2026-11-26
herkunft: 04-Languages/Rust/Tauri/Von der leeren Toolbx zur installierten Flatpak-App.md
---

Manche Befehle hören auf zu lesen, sobald sie haben, was sie brauchen: `grep -q` und `grep -m1` nach dem ersten Treffer, `head` nach der gewünschten Zeilenzahl. Damit schließen sie ihr Ende der Pipe. Schreibt der Befehl davor weiter, scheitert er: Er bekommt das Signal SIGPIPE und endet mit Status 141, oder er meldet einen Schreibfehler wie curl:

```bash
curl -sS https://api.github.com/repos/nushell/nushell/releases/latest | grep -m1 '"tag_name"'
# curl: (23) Failure writing output to destination
```

Ohne `pipefail` zählt nur der Status des letzten Befehls, und der Fehler bleibt unbemerkt. Mit `set -o pipefail`, wie es viele Skripte am Anfang setzen, ist die ganze Pipe fehlgeschlagen. Bei `grep -q` als Bedingung ist das besonders tückisch: Die Bedingung wird gerade dann falsch, wenn es einen Treffer gab.

```bash
set -o pipefail
seq 1 2000000 | grep -q 1; echo $?   # 141
```

Ob es passiert, hängt von der Datenmenge ab. Hat der Befehl davor schon alles in den Puffer der Pipe geschrieben, bevor grep aufhört, merkt er nichts. Bei kurzen Ausgaben fällt der Fehler im Test deshalb oft nicht auf.

## Abhilfe

- **Erst puffern, dann filtern:** `JSON=$(curl -sS …)`, danach `printf '%s' "$JSON" | grep …`.
- **Zu Ende lesen lassen:** `grep 1 >/dev/null` statt `grep -q 1`. Das liest alles und liefert im Beispiel oben 0.
- **Keine Pipe verwenden:** `grep -q 1 < <(seq 1 2000000)` oder `grep -q 1 <<< "$text"`. Der Status des schreibenden Befehls zählt dann nicht mit.

shellcheck kennt das Muster als SC2337. In Version 0.12 meldet es sich allerdings nur, wenn alle optionalen Prüfungen eingeschaltet sind (`shellcheck -o all`).

Die Beispiele mit `seq` sind getestet (bash auf Fedora Sway Atomic 44, 2026-12-15).

## Verbindungen

- [[Statisch gelinkte musl-Binaries sind unabhängig von der glibc-Version]] – das Download-Skript, in dem der Fehler mit curl auffiel, holt ein solches Binary
- [[In Nushell ist PATH eine Liste]] – in Nushell liefert `http get` die Antwort gleich als Datensatz, ohne Pipe zu grep
- [[Auf einem deutschen System findet grep die englischen Feldnamen nicht]] – eine zweite Art, wie grep in Skripten still versagt
- [[Entwickeln auf Fedora Atomic]] – Strukturzettel zu diesem Thema

## Quellen

- [[Von der leeren Toolbx zur installierten Flatpak-App]]
- ShellCheck-Wiki: [SC2337](https://www.shellcheck.net/wiki/SC2337)
- Eigener Test, 2026-12-15
