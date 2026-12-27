---
id: 202612270734
title: Ein ungültiger Wert kann die ganze Konfigurationsdatei außer Kraft setzen
type: zettel
tags:
  - konfiguration/toml
created: 2026-12-27
---

Findet ein Programm in seiner Konfiguration einen Fehler, hat es mehrere Möglichkeiten: den Start abbrechen, nur die eine Einstellung überspringen oder die **ganze Datei** verwerfen und mit den Standardwerten starten.

Der letzte Fall führt leicht in die Irre, weil sich die Folgen an ganz anderer Stelle zeigen. Beobachtet beim Terminal Rio:

```text
TOML parse error at line 25, column 11
25 | backend = "Automatic"
unknown variant `Automatic`, expected one of `Vulkan`, …
Rio will proceed with the default configuration
```

Falsch war nur ein Wert für die Grafikausgabe. Aufgefallen ist aber auch, dass Bash statt Nushell startete, denn die Angabe der Shell stand in derselben Datei und galt damit ebenfalls nicht mehr.

## Praktisch

- Wirken **mehrere** Einstellungen auf einmal nicht, sucht man nicht jede einzeln, sondern einen Fehler in der Datei.
- Das Programm aus einem Terminal starten und die erste Meldung lesen. Beim Start über das Menü sieht man sie womöglich nie.
- Nach einem Update mitdenken: Ein Wert, der bisher galt, kann entfallen sein.

Das Verhalten stammt aus einer Sitzung im November 2026 und wurde nicht nachgestellt. Welche Werte Rio annimmt, hängt von der Version ab.

## Verbindungen

- [[Eine gültige Konfiguration kann trotzdem falsche Werte enthalten]] – der umgekehrte Fall: Das Programm meldet nichts
- [[Ein Fehler in env.nu lässt alle folgenden Zeilen aus]] – auch dort trifft ein Fehler Einstellungen, die selbst richtig sind
- [[In TOML gehört ein Schlüssel zur zuletzt geöffneten Tabelle]] – ein weiterer Grund, warum eine Einstellung nicht wirkt

## Quellen

- Eigene Beobachtung, November 2026
