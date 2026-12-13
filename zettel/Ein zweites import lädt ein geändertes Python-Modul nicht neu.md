---
id: 202612131238
title: Ein zweites import lädt ein geändertes Python-Modul nicht neu
type: zettel
tags:
  - python/tooling
created: 2026-12-13
---

Python lädt ein Modul beim ersten `import` und merkt sich das Ergebnis. Jedes weitere `import` im selben laufenden Programm gibt nur das gemerkte Modul zurück, auch wenn sich die Datei inzwischen geändert hat. In einem Skript fällt das nicht auf, weil es jedes Mal neu startet. In einem Notebook läuft der Kernel dagegen stundenlang, und eine Änderung an der eigenen Moduldatei scheint wirkungslos.

Drei Wege zum neuen Stand:

1. **Kernel neu starten.** Am verlässlichsten, alle Variablen gehen dabei verloren.
2. **Gezielt neu laden:**

   ```python
   import importlib
   importlib.reload(mein_modul)
   ```

3. **Automatisch neu laden** lassen, mit einer Erweiterung von IPython am Anfang des Notebooks:

   ```python
   %load_ext autoreload
   %autoreload 2
   ```

## Die Falle bei from … import

`reload` erneuert das Modul, aber nicht die Namen, die man vorher daraus herausgeholt hat:

```python
import aufgaben
from aufgaben import f
# Datei ändern, dann:
importlib.reload(aufgaben)
aufgaben.f()   # neue Fassung
f()            # immer noch die alte
```

Beim Entwickeln im Notebook ist deshalb `import aufgaben as a` mit `a.f()` die bessere Form. Die Erweiterung `autoreload` hat dieses Problem nicht, sie erneuert auch einzeln importierte Namen.

Hat man nur Dateien im Projektordner geändert und keine Pakete, muss an der virtuellen Umgebung nichts aktualisiert werden.

Geprüft mit Python 3.11: wiederholtes `import`, `reload` und die Falle mit `from`. Die Erweiterung `autoreload` ist in IPython ohne Jupyter ausprobiert.

## Verbindungen

- [[Im Übungsnotebook steht nur der Aufruf, der Inhalt liegt im Modul]] – dort begegnet einem das Problem beim Schreiben der Aufgaben
- [[uv run braucht keine aktivierte Umgebung]] – wann uv die Umgebung selbst anpasst

## Quellen

- Python-Dokumentation: [importlib.reload](https://docs.python.org/3/library/importlib.html#importlib.reload)
- IPython-Dokumentation: [autoreload](https://ipython.readthedocs.io/en/stable/config/extensions/autoreload.html)
