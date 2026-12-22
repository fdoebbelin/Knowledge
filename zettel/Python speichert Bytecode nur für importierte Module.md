---
id: 202612221221
title: Python speichert Bytecode nur für importierte Module
type: zettel
tags:
  - python
created: 2026-12-22
---

Python gilt als Interpretersprache, übersetzt aber jedes Programm zuerst in **Bytecode**. Eine virtuelle Maschine führt ihn dann aus. Der Bytecode importierter Module landet im Ordner `__pycache__`, damit die Übersetzung beim nächsten Start entfällt:

```bash
echo 'x = 1' > modul.py
echo 'import modul; print(modul.x)' > haupt.py
python3 haupt.py
ls __pycache__        # modul.cpython-314.pyc
```

Für `haupt.py` entsteht keine Datei. Das Skript, das man direkt startet, übersetzt Python jedes Mal neu.

- **Schneller wird nur der Start.** Der Bytecode ist derselbe, ob gespeichert oder frisch übersetzt.
- **Die Dateien gehören zu einer Python-Version.** Sie steht im Namen, hier `cpython-314`. Mehrere Versionen kommen sich so nicht in die Quere.
- **Löschen schadet nicht.** Ändert sich der Quelltext, übersetzt Python von selbst neu. Ins Git-Repository gehört `__pycache__` nicht.

Compiler oder Interpreter ist also keine Eigenschaft, die man einer Sprache einfach zuordnen kann. Bei Python stecken beide im selben Programm.

Getestet mit Python 3.14.7 (2026-12-22).

## Verbindungen

- [[Ein vertippter Name fällt in Python erst zur Laufzeit auf]] – was diese Übersetzung prüft und was nicht
- [[Ein zweites import lädt ein geändertes Python-Modul nicht neu]] – innerhalb eines laufenden Programms gilt eine andere Regel als zwischen zwei Starts
- [[Programmieren lernen]] – Strukturzettel zu diesem Thema

## Quellen

- Python-Tutorial: ["Compiled" Python files](https://docs.python.org/3/tutorial/modules.html#compiled-python-files)
- Eigener Test, 2026-12-22
