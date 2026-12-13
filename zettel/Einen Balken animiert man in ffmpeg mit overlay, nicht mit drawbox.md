---
id: 202612131231
title: Einen Balken animiert man in ffmpeg mit overlay, nicht mit drawbox
type: zettel
tags:
  - video/ffmpeg
created: 2026-12-13
---

Ein Fortschrittsbalken, der über die Dauer eines Videos kürzer wird, liegt mit dem Filter `drawbox` nahe: ein gefülltes Rechteck, dessen Breite von der Zeit abhängt.

```text
drawbox=x=0:y=300:w='iw*(1-t/10)':h=18:color=white:t=fill
```

Das läuft ohne Fehlermeldung durch, aber der Balken bleibt stehen. In `drawbox` bedeutet `t` nämlich die **Strichstärke**. Eine Variable für die Zeit kennt der Filter nicht.

## Der Weg über overlay

Man erzeugt den Balken als eigenen Videostrom in voller Breite und schiebt ihn aus dem Bild. `overlay` berechnet die Position für jedes Bild neu, und dort steht `t` für die Zeit in Sekunden:

```text
color=c=white:size=1280x18:duration=10:rate=30[balken];
[hintergrund][balken]overlay=x='-w*t/10':y=662:shortest=1[v]
```

Nach 0 Sekunden liegt der Balken genau im Bild, nach 10 Sekunden ist er links hinausgelaufen. `w` ist hier die Breite des Balkens.

Gemessen mit ffmpeg 9.0 an einem Balken von 10 Sekunden, Anteil der hellen Fläche:

| Filter | nach 1 s | nach 9 s |
| --- | --- | --- |
| `drawbox` | 100 % | 100 % |
| `overlay` | 91 % | 11 % |

Allgemein gilt: Derselbe Buchstabe kann in jedem Filter etwas anderes bedeuten. Welche Variablen ein Ausdruck kennt, steht beim jeweiligen Filter.

## Verbindungen

- [[ffmpeg liest einen Filtergraphen aus einer Datei]] – sinnvoll, sobald solche Ketten länger werden
- [[ffmpeg passt ein Bild ein, ohne es zu beschneiden]] – der Hintergrund unter dem Balken

## Quellen

- ffmpeg-Dokumentation: [drawbox](https://ffmpeg.org/ffmpeg-filters.html#drawbox) und [overlay](https://ffmpeg.org/ffmpeg-filters.html#overlay-1)
