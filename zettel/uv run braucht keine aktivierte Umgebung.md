---
id: 202612130913
title: uv run braucht keine aktivierte Umgebung
type: zettel
tags:
  - python/tooling
created: 2026-12-13
---

Üblich ist: erst die virtuelle Umgebung aktivieren, dann `python` aufrufen. Der Aufruf hängt damit vom Zustand der Shell ab. `uv run` dreht das um und sucht sich die Umgebung selbst:

```nu
uv run skript.py
```

In einem Projekt, also einem Ordner mit `pyproject.toml`, nimmt uv die Umgebung `.venv` dieses Projekts. Fehlt sie, legt uv sie vor dem Start an. Das klappt auch aus einem Unterordner.

## Was daraus folgt

- **Gleicher Befehl in jeder Shell.** In einer Anleitung entfällt die Unterscheidung nach bash, PowerShell und Nushell.
- **Keine vergessene Aktivierung.** Ist gerade eine fremde Umgebung aktiv, ignoriert uv sie und warnt. Nur mit `--active` benutzt es sie.
- **Pakete gehören zum Projekt.** `uv add <paket>` trägt ein Paket in die `pyproject.toml` ein, der nächste Aufruf mit `uv run` findet es.

Außerhalb eines Projekts gibt es keine Projektumgebung. Im Test lief das Skript dort direkt mit dem Python, das uv verwaltet. Pakete eines Projekts stehen dann nicht bereit.

Aktivieren lohnt sich noch, wenn man länger interaktiv arbeitet oder ein Werkzeug das `python` aus dem Suchpfad erwartet.

Geprüft unter Windows mit uv 0.10.4, aufgerufen aus Nushell und PowerShell.

## Verbindungen

- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – der Weg mit Aktivierung, wenn man ihn doch braucht
- [[Mit pixi run nu öffnet sich Nushell in der Pixi-Umgebung]] – derselbe Gedanke bei Conda-Paketen
- [[uv nimmt bei --python auch den Ordner einer Umgebung]] – wenn die Umgebung nicht `.venv` heißt
- [[Rust-Toolchains lassen sich je Container trennen]] – derselbe Gedanke für eine andere Sprache: Werkzeuge je Projekt statt für das ganze System

## Quellen

- Dokumentation von uv: [Running commands in projects](https://docs.astral.sh/uv/concepts/projects/run/)
