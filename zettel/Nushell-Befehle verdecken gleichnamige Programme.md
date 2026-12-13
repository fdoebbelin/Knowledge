---
id: 202611291846
title: Nushell-Befehle verdecken gleichnamige Programme
type: zettel
tags:
  - shell/nushell
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/00 Werkzeuge ins HOME-Verzeichnis installieren.md
---

Nushell bringt eigene Befehle mit, die wie bekannte Programme heißen, etwa `ls`, `uname` oder `open`. Gibt man den Namen ein, hat die Definition der Shell Vorrang. Ein externes Programm sucht Nushell erst, wenn es **keine** eigene Definition mit diesem Namen gibt.

Gewohnte Optionen scheitern dann:

```nu
uname -m
# The `uname` command doesn't have flag `-m`.
```

Mit einem vorangestellten **`^`** ruft man ausdrücklich das externe Programm auf:

```nu
^uname -m | str trim
```

Die eingebauten Befehle liefern strukturierte Daten statt Text, hier reicht `uname | get machine`. Ein externes Programm liefert Text, oft mit Zeilenumbruch am Ende, deshalb das `str trim`.

Dasselbe gilt bei `sudo`: Es startet ein externes Programm und kennt die Befehle von Nushell nicht. `sudo open datei` scheitert, `sudo cat datei` funktioniert.

## Verbindungen

- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – eine zweite Stelle, an der Gewohnheiten aus anderen Shells täuschen
- [[In Nushell ist PATH eine Liste]] – strukturierte Daten statt Text
- [[Eine Closure ist in Nushell kein Text für externe Programme]] – was ein externes Programm als Argument annimmt

## Quellen

- Nushell Book: [Running External Commands](https://www.nushell.sh/book/running_externals.html)
