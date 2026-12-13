---
id: 202612131235
title: Eine Fortschrittsanzeige muss messen statt schätzen
type: zettel
tags:
  - programmieren
created: 2026-12-13
---

Ein Programm zeigte beim Export eines Videos 99 % an und blieb dort stehen. Es sah aus, als hinge es. Tatsächlich rechnete die Anzeige nur aus der verstrichenen Zeit und einer angenommenen Geschwindigkeit, wie weit das Programm sein **müsste**, und war bei 99 % gedeckelt. Mit dem wirklichen Stand hatte sie nichts zu tun.

Eine solche Anzeige ist schlechter als keine. Sie täuscht Wissen vor und führt bei der Fehlersuche in die falsche Richtung.

## Was man messen kann

- **Erledigte Einheiten zählen:** Bilder, Dateien, Zeilen. „7 von 26 Clips“ ist grob, aber wahr.
- **Das Werkzeug fragen:** Viele Programme geben ihren Fortschritt selbst aus.
- **Gar keine Prozentzahl**, wenn der Gesamtumfang unbekannt ist. Ein Hinweis, was gerade geschieht, und die bisherige Dauer genügen dann.

Eine Restzeit darf geschätzt sein, wenn sie auf gemessenem Fortschritt beruht und als Schätzung erkennbar ist.

## Dasselbe bei stillen Fehlern

Verwandt ist der Fall, dass ein Programm eine fehlende Datei übergeht und nichts sagt. Auch hier stimmt das Bild nicht, das der Mensch vor dem Bildschirm bekommt. Besser ist eine Zeile, die nennt, was fehlt und wo gesucht wurde.

## Verbindungen

- [[Ein Agent meldet Erfolg erst nach geprüftem Ergebnis]] – derselbe Grundsatz für Meldungen eines KI-Agenten
- [[ffmpeg fügt gleichartige Clips zusammen, ohne neu zu kodieren]] – wer in Teilen arbeitet, kann die fertigen Teile zählen

## Quellen

- Eigene Beobachtung, November 2026
