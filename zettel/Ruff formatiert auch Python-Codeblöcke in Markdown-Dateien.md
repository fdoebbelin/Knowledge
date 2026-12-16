---
id: 202612161058
title: Ruff formatiert auch Python-Codeblöcke in Markdown-Dateien
type: zettel
tags:
  - python/tooling
created: 2026-12-16
---

`ruff format` beschränkt sich nicht auf `.py`-Dateien. Auch die Python-Codeblöcke in Markdown-Dateien prüft und formatiert es. In einem Repository mit Notizen oder Dokumentation kann `ruff format --check .` deshalb an einer Datei scheitern, die man gar nicht für Code hält:

```text
unformatted: File would be reformatted
 --> notiz.md:5:9
  |
4 | x = 1  # eins
  - yy = 2   # zwei, ausgerichtet
5 + yy = 2  # zwei, ausgerichtet
```

Typischer Auslöser sind Kommentare, die in einem Beispiel mit mehreren Leerzeichen untereinander ausgerichtet wurden. Ruff setzt vor `#` genau zwei Leerzeichen.

## Zwei Wege

- **Mitformatieren:** `ruff format datei.md` bringt die Codeblöcke in Form. Das passt, wenn die Beispiele wie echter Code aussehen sollen.
- **Ausnehmen:** In `pyproject.toml` die Markdown-Dateien ausschließen:

```toml
[tool.ruff]
extend-exclude = ["*.md"]
```

Getestet mit Ruff 0.17.7: Eine `.md`-Datei mit ausgerichtetem Kommentar ließ `--check` scheitern, mit dem Ausschluss lief es durch. Seit welcher Version Ruff Markdown von selbst mitprüft, ist nicht geklärt.

## Verbindungen

- [[Jupytext macht aus einer Markdown-Datei ein Notebook]] – noch ein Fall, in dem Python-Code in Markdown-Dateien lebt und Werkzeuge ihn als Code behandeln

## Quellen

- Eigener Test, 2026-12-16
