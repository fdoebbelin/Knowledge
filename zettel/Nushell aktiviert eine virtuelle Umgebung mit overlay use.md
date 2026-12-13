---
id: 202612130912
title: Nushell aktiviert eine virtuelle Umgebung mit overlay use
type: zettel
tags:
  - shell/nushell
  - python/tooling
created: 2026-12-13
---

Eine virtuelle Umgebung von Python bringt für jede Shell ein eigenes Aktivierungsskript mit. Die bekannten Skripte `activate` (bash), `activate.ps1` (PowerShell) und `activate.bat` (cmd) kann Nushell nicht ausführen, weil es eine andere Sprache spricht. Legt man die Umgebung mit `uv venv` an, liegt daneben aber auch eine `activate.nu`.

Sie wird nicht mit `source` geladen, sondern als **Overlay**:

```nu
overlay use .venv/Scripts/activate.nu   # Windows
overlay use .venv/bin/activate.nu       # Linux
```

Ein Overlay ist eine Schicht aus Befehlen und Umgebungsvariablen, die Nushell über die laufende Sitzung legt und wieder abnehmen kann. Danach zeigt `VIRTUAL_ENV` auf die Umgebung, und `python` kommt aus ihr. Zurück geht es mit:

```nu
deactivate
```

Wer stattdessen `source` benutzt, bekommt einen deutlichen Hinweis: `activate.nu is meant to be used with overlay use, not source`.

Gibt man dem Overlay mit `as` einen eigenen Namen, funktioniert `deactivate` nicht mehr. Dann nimmt man es mit `overlay hide <name>` ab.

Geprüft unter Windows mit Nushell 0.116.1 und uv 0.10.4. Der Pfad für Linux ist nicht eigens ausprobiert.

## Verbindungen

- [[In Nushell ist PATH eine Liste]] – die Aktivierung stellt das Verzeichnis der Umgebung in dieser Liste voran
- [[Nushell-Befehle verdecken gleichnamige Programme]] – ein weiterer Unterschied, der beim Umstieg von bash auffällt
- [[uv run braucht keine aktivierte Umgebung]] – der Weg ganz ohne Aktivierung

## Quellen

- Kommentar am Anfang der von `uv venv` erzeugten `activate.nu`
