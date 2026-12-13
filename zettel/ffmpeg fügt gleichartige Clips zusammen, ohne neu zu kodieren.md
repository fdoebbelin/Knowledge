---
id: 202612131234
title: ffmpeg fügt gleichartige Clips zusammen, ohne neu zu kodieren
type: zettel
tags:
  - video/ffmpeg
created: 2026-12-13
---

Haben mehrere Clips denselben Codec, dieselbe Größe und dieselbe Bildrate, kann ffmpeg sie hintereinanderhängen, ohne ein einziges Bild neu zu berechnen. Die Reihenfolge steht in einer Textdatei:

```text
file 'uebung.mp4'
file 'pause.mp4'
file 'uebung.mp4'
```

```bash
ffmpeg -f concat -safe 0 -i liste.txt -c copy gesamt.mp4
```

`-c copy` übernimmt Bild und Ton unverändert. Das geht sehr schnell und kostet keine Qualität. `-safe 0` erlaubt auch absolute Pfade in der Liste.

## Was daraus folgt

Ein langes Video lässt sich in Teile zerlegen, die man einzeln erzeugt:

- **Wiederholungen nur einmal rendern.** Derselbe Clip darf mehrfach in der Liste stehen.
- **Teile gleichzeitig rendern**, einen je Prozessorkern.
- **Nur Geändertes neu rendern.** Der Rest wird wieder eingefügt.

Voraussetzung ist, dass alle Clips mit denselben Einstellungen entstanden sind, auch beim Ton. Bei unterschiedlichen Clips braucht es den **Filter** `concat`, der neu kodiert.

## Wo die Zeit sonst bleibt

Langsam wird Videoerzeugung in Python, wenn das Programm jedes Einzelbild selbst zeichnet und an ffmpeg weiterreicht. Besser beschreibt Python nur, was zu tun ist, und überlässt das Zeichnen den Filtern von ffmpeg.

Geprüft mit ffmpeg 9.0: zwei Clips von je 10 Sekunden zusammengefügt in 0,4 Sekunden. Ein Video von gut zehn Minuten aus 26 Abschnitten brauchte nur 11 gerenderte Clips.

## Verbindungen

- [[Eine Fortschrittsanzeige muss messen statt schätzen]] – bei einzelnen Clips lässt sich der Fortschritt einfach zählen

## Quellen

- ffmpeg-Dokumentation: [concat demuxer](https://ffmpeg.org/ffmpeg-formats.html#concat-1)
