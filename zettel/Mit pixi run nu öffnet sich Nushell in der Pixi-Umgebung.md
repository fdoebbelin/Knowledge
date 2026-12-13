---
id: 202612130956
title: Mit pixi run nu öffnet sich Nushell in der Pixi-Umgebung
type: zettel
tags:
  - shell/nushell
  - python/tooling
created: 2026-12-13
---

Pixi ist ein Paketmanager für Conda-Pakete. Er legt für jedes Projekt, also jeden Ordner mit einer `pixi.toml`, eine eigene Umgebung an. `pixi run` startet einen Befehl in dieser Umgebung, und dieser Befehl darf auch eine Shell sein:

```nu
pixi run nu
```

In der neuen Nushell zeigt `$env.CONDA_PREFIX` auf die Umgebung des Projekts. Mit `exit` ist man wieder draußen, die ursprüngliche Shell bleibt unverändert.

## Die laufende Shell aktivieren

Ohne neue Shell geht es mit `pixi shell-hook`. Der Befehl gibt Nushell-Code aus, der die Umgebungsvariablen setzt. Nushell kann erzeugten Code nicht direkt ausführen, deshalb braucht es eine Datei als Zwischenschritt:

```nu
pixi shell-hook --shell nushell | save -f hook.nu
source hook.nu
```

Die zwei Zeilen nacheinander eingeben: `source` liest die Datei schon beim Einlesen des Codes, sie muss dann also bereits da sein. Die Datei enthält absolute Pfade dieses Rechners und gehört nicht ins Repository.

## Vervollständigung

Laut Dokumentation gehören diese Zeilen in die Konfigurationsdatei von Nushell, deren Pfad `$nu.config-path` nennt:

```nu
mkdir $"($nu.data-dir)/vendor/autoload"
pixi completion --shell nushell | save --force $"($nu.data-dir)/vendor/autoload/pixi-completions.nu"
```

## Was geprüft ist

Geprüft unter Windows mit Pixi 0.64.0 und Nushell 0.116.1: `pixi run nu` mit einem einzelnen Befehl (`nu -c`) und der Weg über `shell-hook`. Nicht erprobt ist, ob `pixi shell` unter Windows eine brauchbare Nushell mit aktivierter Umgebung öffnet. Die Dokumentation sagt dazu nichts.

## Verbindungen

- [[uv run braucht keine aktivierte Umgebung]] – derselbe Gedanke: Das Werkzeug startet den Befehl in der Umgebung, statt dass man sie vorher aktiviert
- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – der Weg bei Umgebungen von Python
- [[Eine Closure ist in Nushell kein Text für externe Programme]] – auch dort geht es um die Grenze zwischen Code und Text

## Quellen

- Dokumentation von Pixi: [Installation, Abschnitt Autocompletion](https://pixi.prefix.dev/latest/installation/) und [pixi shell-hook](https://pixi.prefix.dev/latest/reference/cli/pixi/shell-hook/)
