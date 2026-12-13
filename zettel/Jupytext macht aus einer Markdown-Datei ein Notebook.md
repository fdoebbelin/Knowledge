---
id: 202612131237
title: Jupytext macht aus einer Markdown-Datei ein Notebook
type: zettel
tags:
  - python/tooling
created: 2026-12-13
---

Ein Jupyter-Notebook ist eine JSON-Datei, in der Text, Code, Ausgaben und Verwaltungsdaten gemischt sind. Das liest sich schlecht, und in Git ändert schon ein erneutes Ausführen die Datei. Jupytext überführt Notebooks in gewöhnliches Markdown und zurück:

```bash
jupytext --to ipynb kapitel.md    # Markdown → Notebook
jupytext --to md kapitel.ipynb    # Notebook → Markdown
```

Fließtext wird zu Textzellen, jeder mit `python` gekennzeichnete Codeblock zu einer Codezelle. Auch Blöcke in anderen Sprachen können ausführbar werden: Aus JavaScript wird eine Zelle mit `%%javascript`. Reine Lesebeispiele setzt man deshalb in eine eigens markierte Region.

Dieselbe Datei lässt sich also in Obsidian lesen, in jedem Editor bearbeiten und in JupyterLab ausführen. Mit der mitgelieferten Erweiterung öffnet JupyterLab die Markdown-Datei auch direkt, über „Open With“ und „Notebook“.

## Ausgaben bleiben draußen

Die Markdown-Datei enthält nur Text und Code, **keine Ergebnisse**. Für Git ist das ein Vorteil. Wer Ausgaben behalten will, koppelt beide Formate:

```bash
jupytext --set-formats ipynb,md kapitel.ipynb
jupytext --sync kapitel.ipynb
```

Dann stehen die Ergebnisse im Notebook und der Inhalt in beiden Dateien. Wandelt man eine Markdown-Datei dagegen einfach erneut um, wird das vorhandene Notebook ersetzt. `--update` erhält dessen Ausgaben.

Geprüft mit Jupytext 1.19.8, ohne Installation über `uvx jupytext`: Umwandlung in beide Richtungen und das Verhalten der Ausgaben. Nicht eigens ausprobiert sind die Kopplung, `--update` und das direkte Öffnen in JupyterLab. Das Verhalten bei JavaScript stammt aus der Arbeit an einem eigenen Kurs.

## Verbindungen

- [[uv run braucht keine aktivierte Umgebung]] – so startet man JupyterLab aus einem Projekt
- [[Im Übungsnotebook steht nur der Aufruf, der Inhalt liegt im Modul]] – hält die Markdown-Datei kurz
- [[Binärdateien lassen ein Git-Repository schnell wachsen]] – Bilder in Notebook-Ausgaben haben denselben Effekt

## Quellen

- Dokumentation: [Jupytext](https://jupytext.readthedocs.io/)
