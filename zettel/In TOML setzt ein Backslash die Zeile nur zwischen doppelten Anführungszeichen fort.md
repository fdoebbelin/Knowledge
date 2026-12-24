---
id: 202612241539
title: In TOML setzt ein Backslash die Zeile nur zwischen doppelten Anführungszeichen fort
type: zettel
tags:
  - konfiguration/toml
created: 2026-12-24
---

TOML kennt zwei Arten mehrzeiliger Texte. Sie sehen fast gleich aus, behandeln den Backslash aber verschieden:

| Schreibweise | Name | Backslash am Zeilenende |
|---|---|---|
| `"""…"""` | basic string | hängt die nächste Zeile an; der Umbruch und die Einrückung der nächsten Zeile entfallen |
| `'''…'''` | literal string | bleibt als Zeichen stehen, ebenso der Umbruch |

```toml
a = """A\
   B"""      # ergibt AB
b = '''A\
   B'''      # ergibt A, Backslash, Umbruch, drei Leerzeichen, B
```

In einfachen Anführungszeichen gibt es **gar keine** Escape-Sequenzen. Das ist praktisch für reguläre Ausdrücke und Windows-Pfade, weil man dort keinen Backslash verdoppeln muss.

## Wo es auffällt

Ein langer Prompt für Starship wird gern auf mehrere Zeilen verteilt. Mit `"""` und Backslash am Ende entsteht daraus eine einzige Zeile. Mit `'''` meldete Starship `Error parsing "format"` und zeigte nur ein `>`.

Getestet mit Starship 1.28.1 und dem Python-Modul `tomllib` (2026-12-24).

## Verbindungen

- [[In TOML gehört ein Schlüssel zur zuletzt geöffneten Tabelle]] – die andere Falle, die dort ohne Meldung bleibt
- [[In Anführungszeichen ist die Tilde kein Home-Verzeichnis]] – auch in der Shell entscheidet die Art der Anführungszeichen, was ersetzt wird

## Quellen

- TOML 1.0.0: [String](https://toml.io/en/v1.0.0#string)
- Eigener Test, 2026-12-24
