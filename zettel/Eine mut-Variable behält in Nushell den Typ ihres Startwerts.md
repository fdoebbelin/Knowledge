---
id: 202612270723
title: Eine mut-Variable behält in Nushell den Typ ihres Startwerts
type: zettel
tags:
  - shell/nushell
created: 2026-12-27
---

Mit `mut` legt man in Nushell eine Variable an, deren Wert sich ändern darf. Der **Typ** steht dagegen mit dem Startwert fest. Bei einem Record gehören die Namen der Felder zum Typ:

```nu
mut antwort = {ok: 1}
$antwort = {fehler: "kaputt"}
# Types 'record<ok: int>' and 'record<fehler: string>' are not compatible
```

Die Meldung kommt vom Parser, also bevor auch nur eine Zeile gelaufen ist. Ein Skript bricht deshalb auch dann ab, wenn die Zuweisung in einem selten benutzten Zweig steht.

Wer verschieden aufgebaute Records zuweisen will, gibt den Typ allgemeiner an:

```nu
mut antwort: record = {ok: 1}
$antwort = {fehler: "kaputt"}
```

Ein einzelnes Feld lässt sich auch ohne diese Angabe ergänzen: `$antwort.neu = 3`.

Geprüft mit Nushell 0.116.0.

## Verbindungen

- [[Eine Closure kann in Nushell keine mut-Variable benutzen]] – die zweite Einschränkung veränderlicher Variablen
- [[In Nushell ist PATH eine Liste]] – auch dort entscheidet der Typ, was man zuweisen kann

## Quellen

- Nushell-Buch: [Variables](https://www.nushell.sh/book/variables.html)
- Eigener Test, 2026-12-27
