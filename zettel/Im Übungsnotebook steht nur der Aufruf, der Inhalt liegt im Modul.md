---
id: 202612131239
title: Im Übungsnotebook steht nur der Aufruf, der Inhalt liegt im Modul
type: zettel
tags:
  - programmieren/didaktik
created: 2026-12-13
---

Interaktive Übungen in einem Notebook brauchen Code: für die Bedienelemente, die Aufgabendaten, die Prüfung. Steht das alles in den Zellen, sehen Lernende vor jeder Aufgabe zwanzig Zeilen, die sie nicht verstehen sollen, und mittendrin die Lösung.

Besser verteilt man es auf drei Stellen:

| Ort | Inhalt |
| --- | --- |
| Mechanik-Modul | Bedienelemente und Prüfung, ohne Aufgaben |
| Inhalts-Modul, eines je Lernabschnitt | Aufgaben, Lösungen und Tests als Daten |
| Notebook | Erklärtext und je Aufgabe ein Aufruf |

```python
import m2_aufgaben as m2

m2.tracing("A1")
```

Das hat drei Vorteile:

- **Für Lernende** bleibt das Notebook lesbar. Code, der darin steht, ist Code, um den es geht.
- **Für Lehrende** kommt ein neuer Lernabschnitt mit einem weiteren Inhalts-Modul aus.
- **Für die Pflege** gibt es jede Funktion nur einmal.

## Aus dem Blick ist nicht geschützt

Die Lösungen liegen weiter als lesbare Datei daneben. Zum Üben reicht das, denn es verhindert das versehentliche Mitlesen. Für eine Prüfung taugt es nicht.

Ob eine Aufgabe überhaupt eine automatische Prüfung bekommt, hängt vom Übungsziel ab. Beim Schreiben eigener Funktionen hilft eine sofortige Meldung mit Aufruf, erwartetem und erhaltenem Wert. Beim Nachvollziehen von Code verleitet ein Prüfknopf dagegen zum Raten.

## Verbindungen

- [[Jupytext macht aus einer Markdown-Datei ein Notebook]] – das Notebook selbst kann eine Markdown-Datei sein
- [[Ein zweites import lädt ein geändertes Python-Modul nicht neu]] – die typische Falle beim Schreiben der Module
- [[Eine Tracing-Aufgabe verlangt eine eigene Vorhersage vor der Lösung]] – warum dort bewusst nicht sofort geprüft wird

## Quellen

- Eigene Kursentwicklung, November 2026
