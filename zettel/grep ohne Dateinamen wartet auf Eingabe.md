---
id: 202612270753
title: grep ohne Dateinamen wartet auf Eingabe
type: zettel
tags:
  - shell
created: 2026-12-27
---

Bekommt `grep` keine Datei genannt, liest es von der Standardeingabe. Das ist in einer Pipe erwünscht und wird zur Falle, wenn die Dateiliste aus einem anderen Befehl kommt:

```bash
grep muster $(git ls-files '*.txt')
```

Findet `git ls-files` nichts, bleibt `grep muster` übrig. Der Befehl wartet dann still auf Eingaben. In einem Skript sieht das aus, als hinge das Programm, denn eine Meldung gibt es nicht.

`xargs` übergibt die Liste zuverlässiger:

```bash
git ls-files -z '*.txt' | xargs -0 -r grep muster
```

- `-r` startet `grep` gar nicht erst, wenn die Liste leer ist.
- `-z` und `-0` trennen die Namen so, dass auch Leerzeichen und Umlaute heil ankommen.

Innerhalb eines Repositorys geht es noch kürzer: `git grep muster -- '*.txt'` sucht selbst und wartet nie.

Dasselbe Verhalten haben viele Programme, die Dateien oder die Standardeingabe lesen, etwa `cat`, `sort` und `wc`.

Getestet mit GNU grep und GNU xargs.

## Verbindungen

- [[Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze]] – der allgemeine Schutz gegen Programme, die still warten
- [[Ein Suchmuster ohne Treffer bleibt in Bash als Text stehen]] – eine andere Überraschung, wenn keine Datei passt
- [[Git maskiert Umlaute in Dateinamen]] – wozu `-z` bei Git sonst noch gut ist

## Quellen

- Handbuchseiten `grep(1)` und `xargs(1)`
- Eigener Test, 2026-12-27
