---
id: 202612131240
title: Python-Umgebungen und Notebooks
type: struktur
tags:
  - python/tooling
created: 2026-12-13
---

Das Werkzeug rund um Python: in welcher Umgebung ein Programm läuft und wie man mit Notebooks arbeitet, ohne dass sie unübersichtlich werden. Zum Schluss Fallen einzelner Werkzeuge. Die Abschnitte lassen sich unabhängig voneinander lesen.

## Umgebungen

- [[uv run braucht keine aktivierte Umgebung]] – der einfachste Weg, in jeder Shell gleich
- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – wenn man in Nushell doch aktivieren will
- [[uv nimmt bei --python auch den Ordner einer Umgebung]] – eine Umgebung, die nicht `.venv` heißt
- [[pixi lohnt sich, sobald ein Projekt native Bibliotheken braucht]] – wann man von uv zu pixi wechselt
- [[Mit pixi run nu öffnet sich Nushell in der Pixi-Umgebung]] – Umgebungen aus Conda-Paketen

## Notebooks

- [[Jupytext macht aus einer Markdown-Datei ein Notebook]] – Notebooks, die sich in Git und im Editor gut lesen
- [[Im Übungsnotebook steht nur der Aufruf, der Inhalt liegt im Modul]] – Code auslagern, damit das Notebook lesbar bleibt
- [[Ein zweites import lädt ein geändertes Python-Modul nicht neu]] – die Falle, sobald man eigene Module bearbeitet

## Werkzeuge und Fallstricke

- [[Ruff formatiert auch Python-Codeblöcke in Markdown-Dateien]] – warum die Formatprüfung an einer Notiz scheitern kann
- [[Eine Datei aus Pythons tempfile ist nur für den Besitzer lesbar]] – Rechte beim sicheren Ersetzen einer Datei nicht verlieren

Wie man Programmieren lernt und lehrt, steht unter [[Programmieren lernen]].
