---
id: 202612130911
title: Eine Closure ist in Nushell kein Text für externe Programme
type: zettel
tags:
  - shell/nushell
created: 2026-12-13
---

In Nushell steht `$in` für das, was aus der Pipeline kommt. Viele eingebaute Befehle erwarten eine **Closure**, also ein Stück Code in geschweiften Klammern, das sie selbst ausführen:

```nu
[1 2 3] | each {|| $in * 2 }
```

Es liegt nahe, das auf externe Programme zu übertragen. Das scheitert:

```nu
"echo hallo" | bash -c {|| $in }
# Can't convert to string. – can't convert closure to string
```

Ein externes Programm bekommt als Argumente nur Text. Mit einer Closure von Nushell kann es nichts anfangen, und Nushell führt sie an dieser Stelle auch nicht aus. Richtig ist der **Wert** selbst:

```nu
"echo hallo" | bash -c $in
```

Hier setzt Nushell den Inhalt der Pipeline als Argument ein. Liest das Programm von der Standardeingabe, braucht es `$in` gar nicht:

```nu
"echo hallo" | bash
```

So lässt sich auch ein Installationsskript aus dem Netz ausführen: `http get <url> | bash`. Das Skript läuft dann ungelesen mit den eigenen Rechten. Besser speichert man es zuerst und sieht es sich an.

**Merkregel:** Geschweifte Klammern für Befehle von Nushell, der bloße Wert für alles andere.

Geprüft mit Nushell 0.116.1 und der bash aus Git für Windows.

## Verbindungen

- [[Nushell-Befehle verdecken gleichnamige Programme]] – woran man erkennt, ob man einen eingebauten Befehl oder ein externes Programm aufruft
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – eine andere Klammer, die mehr tut, als man erwartet
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – eine Falle bei Installationsskripten in bash

## Quellen

- Nushell Book: [Running External Commands](https://www.nushell.sh/book/running_externals.html)
