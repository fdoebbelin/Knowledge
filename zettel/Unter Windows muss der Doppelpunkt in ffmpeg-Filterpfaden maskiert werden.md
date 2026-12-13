---
id: 202612131233
title: Unter Windows muss der Doppelpunkt in ffmpeg-Filterpfaden maskiert werden
type: zettel
tags:
  - video/ffmpeg
  - windows
created: 2026-12-13
---

Im Filtergraphen von ffmpeg trennt der Doppelpunkt die Optionen eines Filters. Ein Windows-Pfad enthält aber selbst einen, hinter dem Laufwerksbuchstaben. Anführungszeichen allein genügen nicht:

```text
drawtext=fontfile='C:/Windows/Fonts/arial.ttf':text='Hallo'
```

```text
No option name near '/Windows/Fonts/arial.ttf:text=Hallo…'
```

ffmpeg hat den Pfad nach `C` abgeschnitten. Der Doppelpunkt braucht zusätzlich einen Backslash, und die Trenner im Pfad schreibt man als Schrägstriche:

```text
drawtext=fontfile='C\:/Windows/Fonts/arial.ttf':text='Hallo'
```

Der Grund sind zwei Ebenen. Zuerst zerlegt ffmpeg den Graphen in Filter und entfernt dabei die Anführungszeichen. Danach zerlegt es die Optionen des einzelnen Filters, und erst dort zählt der Backslash. Es braucht deshalb **beides**: Ohne die Anführungszeichen geht der Backslash schon auf der ersten Ebene verloren, und derselbe Fehler kommt wieder.

In Python genügt eine kleine Funktion für alle Pfade, die in einen Filter wandern:

```python
def filterpfad(pfad):
    return pfad.replace("\\", "/").replace(":", "\\:")
```

Das Ergebnis steht im Filter weiterhin in einfachen Anführungszeichen.

Das betrifft nur Pfade **innerhalb** von Filtern, etwa `fontfile=` und `textfile=`. Bei `-i` und beim Namen der Ausgabedatei steht der Pfad unverändert.

Unter Linux fällt der Fehler nicht auf, weil Pfade dort selten Doppelpunkte enthalten. Ein dort geschriebenes Skript scheitert dann erst unter Windows.

Geprüft mit ffmpeg 9.0 unter Windows.

## Verbindungen

- [[ffmpeg liest einen Filtergraphen aus einer Datei]] – spart die Maskierung für die Shell, nicht die für ffmpeg
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – auch dort hat ein gewöhnliches Zeichen an einer Stelle eine besondere Bedeutung

## Quellen

- ffmpeg-Dokumentation: [Notes on filtergraph escaping](https://ffmpeg.org/ffmpeg-filters.html#Notes-on-filtergraph-escaping)
