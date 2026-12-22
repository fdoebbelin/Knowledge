---
id: 202612221220
title: Ein vertippter Name fällt in Python erst zur Laufzeit auf
type: zettel
tags:
  - python
  - programmieren/didaktik
created: 2026-12-22
---

Zwei Tippfehler, zwei verschiedene Fehlerarten:

```python
print("vorher")
whlie True:        # SyntaxError
    pass
```

```python
print("vorher")
prnit("x")         # NameError
```

Beim ersten Programm erscheint „vorher“ **nicht**. Python übersetzt die ganze Datei, bevor es die erste Zeile ausführt, und `whlie True:` passt in keine Regel der Sprache.

Beim zweiten erscheint „vorher“, dann bricht das Programm ab. `prnit("x")` ist ein formal richtiger Funktionsaufruf. Ob es den Namen gibt, prüft Python erst, wenn es die Zeile ausführt, denn er könnte bis dahin noch definiert werden.

Daraus folgt: Ein vertippter Name in einem selten benutzten Zweig bleibt unentdeckt, bis das Programm dort vorbeikommt. Dass ein Programm startet, beweist also wenig. Linter wie Ruff oder Pyflakes finden unbekannte Namen, ohne das Programm auszuführen, und Tests führen auch die seltenen Zweige aus.

Für den Unterricht ist `prnit` deshalb ein schlechtes Beispiel für einen Syntaxfehler, `whlie` ein gutes. In beiden Fällen schlägt Python 3.14 das richtige Wort vor („Did you mean: 'print'?“).

Beide Programme sind mit Python 3.14.7 getestet (2026-12-22).

## Verbindungen

- [[Python speichert Bytecode nur für importierte Module]] – das Ergebnis der Übersetzung, die vor dem Start läuft
- [[Ein Bug ist ein technischer Fehler und ein falsches Bild im Kopf zugleich]] – hier ist das falsche Bild, Python prüfe vorab alles
- [[Eine Tracing-Aufgabe verlangt eine eigene Vorhersage vor der Lösung]] – „Erscheint ‚vorher‘?“ ist eine gute Frage dafür
- [[Programmieren lernen]] – Strukturzettel zu diesem Thema

## Quellen

- Python-Tutorial: [Errors and Exceptions](https://docs.python.org/3/tutorial/errors.html)
- Eigener Test, 2026-12-22
