---
id: 202612131236
title: Videos mit ffmpeg
type: struktur
tags:
  - video/ffmpeg
created: 2026-12-13
---

Videos aus Bildern, Texten und Ton erzeugen, meist aus einem Skript heraus. Zuerst einzelne Bausteine für das Bild, dann das Schreiben längerer Filter und zuletzt, wie man ein langes Video zügig zusammensetzt. Die Beispiele sind mit ffmpeg 9.0 geprüft, das Verhalten unter Fedora mit 8.1.2.

## Bild und Bewegung

- [[ffmpeg passt ein Bild ein, ohne es zu beschneiden]] – ganz zeigen oder die Fläche füllen
- [[Einen Balken animiert man in ffmpeg mit overlay, nicht mit drawbox]] – Bewegung über die Zeit, und warum der naheliegende Filter stehen bleibt

## Filter schreiben

- [[ffmpeg liest einen Filtergraphen aus einer Datei]] – lange Filter aus der Kommandozeile herausholen
- [[Unter Windows muss der Doppelpunkt in ffmpeg-Filterpfaden maskiert werden]] – die Falle bei Schriften und Textdateien

## Rendern

- [[Das ffmpeg aus den Fedora-Quellen kann kein H.264 erzeugen]] – zuerst prüfen, ob der gewünschte Encoder wirklich funktioniert
- [[ffmpeg fügt gleichartige Clips zusammen, ohne neu zu kodieren]] – in Teilen arbeiten und nur Geändertes neu rechnen
- [[Eine Fortschrittsanzeige muss messen statt schätzen]] – was man während des Renderns ehrlich anzeigen kann
