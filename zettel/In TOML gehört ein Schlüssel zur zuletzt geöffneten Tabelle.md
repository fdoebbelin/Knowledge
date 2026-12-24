---
id: 202612241538
title: In TOML gehört ein Schlüssel zur zuletzt geöffneten Tabelle
type: zettel
tags:
  - konfiguration/toml
created: 2026-12-24
---

In einer TOML-Datei öffnet eine Zeile in eckigen Klammern eine **Tabelle**. Jeder Schlüssel danach gehört zu ihr, bis die nächste Tabelle beginnt oder die Datei endet. Leerzeilen und Kommentare beenden sie nicht. Einen Weg zurück auf die oberste Ebene gibt es nicht.

## Die Falle

In dieser Konfiguration für den Prompt Starship soll `format` das Layout festlegen:

```toml
palette = 'werkstatt'

[palettes.werkstatt]
rahmen = '#7aa2f7'

format = "[╭─](rahmen)$character"
```

Gelesen wird aber `palettes.werkstatt.format`. Auf der obersten Ebene fehlt der Schlüssel, und Starship zeigt den Standard-Prompt, **ohne Fehlermeldung**. Die Datei ist gültiges TOML, nur bedeutet sie etwas anderes.

## Die Regel

Alle Schlüssel der obersten Ebene stehen **vor** der ersten Tabelle:

```toml
palette = 'werkstatt'
format = "[╭─](rahmen)$character"

[palettes.werkstatt]
rahmen = '#7aa2f7'
```

Wirkt eine Einstellung nicht, lohnt der Blick auf das, was das Programm tatsächlich gelesen hat. Bei Starship zeigt das `starship print-config`: Dort stand `format` unter `[palettes.werkstatt]`.

Getestet mit Starship 1.28.1 und dem Python-Modul `tomllib` (2026-12-24).

## Verbindungen

- [[In TOML setzt ein Backslash die Zeile nur zwischen doppelten Anführungszeichen fort]] – die zweite Falle bei mehrzeiligen Werten
- [[Eine gültige Konfiguration kann trotzdem falsche Werte enthalten]] – warum eine Syntaxprüfung hier nichts findet

## Quellen

- TOML 1.0.0: [Table](https://toml.io/en/v1.0.0#table)
- Eigener Test, 2026-12-24
