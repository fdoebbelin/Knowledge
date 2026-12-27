---
id: 202612270724
title: Eine Closure kann in Nushell keine mut-Variable benutzen
type: zettel
tags:
  - shell/nushell
created: 2026-12-27
---

Wer in Nushell mit `each` etwas aufsummieren will, schreibt leicht das, was in anderen Sprachen funktioniert:

```nu
mut summe = 0
[1 2 3] | each {|x| $summe += $x }
# Capture of mutable variable.
```

Eine Closure darf veränderliche Variablen aus ihrer Umgebung nicht einfangen. Das gilt schon fürs **Lesen**, nicht erst fürs Ändern. Drei Auswege:

**Das Ergebnis zurückgeben.** Meist braucht es die Variable gar nicht:

```nu
[1 2 3] | reduce {|x, summe| $summe + $x }    # 6
```

**Eine Schleife nehmen.** Der Rumpf von `for` ist ein Block, keine Closure, und darf die Variable ändern:

```nu
mut summe = 0
for x in [1 2 3] { $summe += $x }
```

**Den Wert festhalten**, wenn die Closure ihn nur lesen soll:

```nu
let fest = $summe
[1 2] | each {|x| $x + $fest }
```

Dasselbe gilt für Fehler, die man beim Abarbeiten einer Liste sammeln will: Jede Closure gibt ihr Ergebnis als Wert zurück, ausgewertet wird danach.

Geprüft mit Nushell 0.116.0.

## Verbindungen

- [[Eine mut-Variable behält in Nushell den Typ ihres Startwerts]] – die andere Einschränkung von `mut`
- [[Eine Closure ist in Nushell kein Text für externe Programme]] – was eine Closure ist und wer sie ausführt

## Quellen

- Nushell-Buch: [Variables](https://www.nushell.sh/book/variables.html)
- Eigener Test, 2026-12-27
