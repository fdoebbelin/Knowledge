---
id: 202612131232
title: ffmpeg liest einen Filtergraphen aus einer Datei
type: zettel
tags:
  - video/ffmpeg
created: 2026-12-13
---

Ein Filtergraph mit mehreren Texten, Bildern und Tonspuren wird schnell unhandlich. Auf der Kommandozeile kommt dazu, dass jede Shell Anführungszeichen und Sonderzeichen anders behandelt. ffmpeg kann den Graphen deshalb aus einer Datei lesen. Dazu setzt man einen Schrägstrich vor den Namen der Option:

```bash
ffmpeg -i bild.jpg -i ton.mp3 -/filter_complex graph.txt -map "[v]" ausgabe.mp4
```

Das Muster `-/option datei` gilt seit ffmpeg 7.0 für alle Optionen: Der Inhalt der Datei wird zum Wert der Option.

## Die alte Option gibt es nicht mehr

Viele Anleitungen und Skripte verwenden dafür noch `-filter_complex_script`. ffmpeg 9.0 bricht damit ab:

```text
Unrecognized option 'filter_complex_script'.
Error splitting the argument list: Option not found
```

Ab welcher Version genau sie fehlt, ließ sich im Änderungsprotokoll nicht finden. Umstellen muss man nur den Namen, die Datei bleibt gleich.

Ein Skript, das jahrelang lief, kann also nach einem Update von ffmpeg stehen bleiben. Ruft es ffmpeg als Unterprozess auf, sollte es dessen Fehlerausgabe anzeigen. Sonst sieht man nur einen nichtssagenden Exit-Code.

Geprüft mit ffmpeg 9.0 unter Windows.

## Verbindungen

- [[Unter Windows muss der Doppelpunkt in ffmpeg-Filterpfaden maskiert werden]] – die Maskierung im Graphen bleibt auch in einer Datei nötig
- [[Einen Balken animiert man in ffmpeg mit overlay, nicht mit drawbox]] – ein Beispiel für einen solchen Graphen

## Quellen

- ffmpeg: [Changelog](https://github.com/FFmpeg/FFmpeg/blob/master/Changelog), Einträge zu 6.0 und 7.0
- ffmpeg-Dokumentation: [Options](https://ffmpeg.org/ffmpeg.html#Options)
