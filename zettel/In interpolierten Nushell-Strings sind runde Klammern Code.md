---
id: 202611291847
title: In interpolierten Nushell-Strings sind runde Klammern Code
type: zettel
tags:
  - shell/nushell
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/00 Werkzeuge ins HOME-Verzeichnis installieren.md
---

In Nushell beginnt ein interpolierter String mit `$"` oder `$'`. Alles in **runden Klammern** darin wird als Ausdruck **ausgeführt** und durch das Ergebnis ersetzt:

```nu
let name = "welt"
$"Hallo ($name)"
```

## Die Falle bei regulären Ausdrücken

Runde Klammern gehören auch zur Syntax regulärer Ausdrücke. Mischt man beides, versucht Nushell, den Inhalt einer Gruppe auszuführen:

```nu
$assets | where name =~ $'($arch).*\.tar\.(xz|gz)$'
# Nushell führt (xz|gz) als Pipeline aus; ohne ein Programm gz: Command `gz` not found
```

Mit doppelten Anführungszeichen, `$"…"`, scheitert dasselbe Muster schon früher: Dort wertet Nushell Rückstriche als Escape-Zeichen aus, und `\.` ist keines (`unrecognized escape sequence`). Geprüft mit Nushell 0.116.1.

Zwei Auswege:

```nu
# in zwei Filter trennen, nur der erste interpoliert
$assets | where name =~ $arch | where name =~ '\.tar\.(xz|gz)$'

# oder das Muster zusammensetzen
let muster = ($arch + '.*\.tar\.(xz|gz)$')
$assets | where name =~ $muster
```

In einfachen Anführungszeichen **ohne** `$` bleibt der Text, wie er ist. Auch ein Wort ganz ohne Anführungszeichen, das eine Klammer enthält, kann interpoliert werden. Muster setzt man deshalb in Anführungszeichen.

## Verbindungen

- [[Nushell-Befehle verdecken gleichnamige Programme]] – ein weiterer Stolperstein beim Umstieg
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – eine Falle desselben Installationsskripts in der Bash-Fassung

## Quellen

- Nushell Book: [Working with strings](https://www.nushell.sh/book/working_with_strings.html)
