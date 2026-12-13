---
id: 202612131230
title: ffmpeg passt ein Bild ein, ohne es zu beschneiden
type: zettel
tags:
  - video/ffmpeg
created: 2026-12-13
---

Passt das Seitenverhältnis eines Bildes nicht zum Video, gibt es zwei Möglichkeiten: Das ganze Bild zeigen und den Rest auffüllen, oder die Fläche füllen und etwas abschneiden. In CSS heißen sie `contain` und `cover`.

**Ganz sichtbar, Rest aufgefüllt:**

```text
scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2:color=black
```

**Fläche gefüllt, Überstand abgeschnitten:**

```text
scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720
```

`decrease` verkleinert so weit, dass das Bild in den Rahmen passt. `increase` wählt die Größe, bei der es ihn mindestens ausfüllt. Das Seitenverhältnis bleibt in beiden Fällen erhalten. `pad` setzt das Bild auf eine größere Fläche, die Ausdrücke in Klammern zentrieren es.

Für Anleitungen und Fotos, bei denen jedes Detail zählt, ist das Einpassen die sichere Wahl. Beim Füllen fehlen sonst zum Beispiel Hände oder Füße am Bildrand.

Ohne `force_original_aspect_ratio` verzerrt `scale=1280:720` das Bild.

Geprüft mit ffmpeg 9.0: Aus einem Hochformat von 400 × 800 entsteht mit beiden Ketten ein Bild von 1280 × 720.

## Verbindungen

- [[Einen Balken animiert man in ffmpeg mit overlay, nicht mit drawbox]] – was man über das eingepasste Bild legen kann

## Quellen

- ffmpeg-Dokumentation: [scale](https://ffmpeg.org/ffmpeg-filters.html#scale-1) und [pad](https://ffmpeg.org/ffmpeg-filters.html#pad-1)
