---
id: 202612161050
title: Monitorpositionen gehören entweder in kanshi oder in die Sway-Konfiguration
type: zettel
tags:
  - linux/sway
created: 2026-12-16
---

Unter Sway lassen sich Monitore an zwei Stellen einstellen:

- in der Sway-Konfiguration mit `output DP-1 position 0,0 …`,
- in kanshi, das je nach angeschlossenen Geräten ein Profil wählt.

Stehen Positionen an **beiden** Stellen, fällt das lange nicht auf, weil kanshi die Werte aus Sway überschreibt. Erst wenn kanshi scheitert oder kein Profil passt, gelten wieder die `output`-Zeilen aus Sway. Die wurden vielleicht für einen anderen Monitor oder eine andere Anordnung geschrieben.

## Was passieren kann

Beobachtet an einem Laptop mit neuem zweitem Monitor: Ein kanshi-Profil scheiterte an einem Modus, den der Monitor nicht kannte. Eine alte `output`-Zeile setzte den Monitor auf `0,0`, wo schon das Laptop-Panel stand. Beide Ausgaben **überlappten** sich, und die Menüs der Desktop-Shell öffneten sich nur noch als schwarze Fläche. Ohne Überlappung funktionierten sie wieder.

Ohne die alte Zeile hätte Sway den neuen Monitor von sich aus neben die vorhandene Ausgabe gestellt – nicht ideal, aber benutzbar.

## Faustregel

- Wer kanshi verwendet, setzt Position, Modus und Skalierung **nur dort**.
- Eine `output`-Datei, die nur noch Altlast ist, aus `config.d/` herausschieben statt löschen. Dann bleibt sie als Sicherung, Sway liest sie aber nicht mehr. Danach `swaymsg reload`.
- Nach einem Monitorwechsel mit `swaymsg -t get_outputs` prüfen, ob zwei Ausgaben dieselbe Position haben.

## Beim Umzug nach kanshi

Zieht man `output`-Zeilen aus Sway nach kanshi um, muss man die Position umschreiben. Sway nimmt `position 0 900` und `position 0,900`, kanshi **nur** die Form mit Komma. Mit Leerzeichen lehnt kanshi die ganze Datei ab, hier bei `kanshictl reload`:

```text
invalid output position: missing x/y
(on line 2)
failed to parse config file
```

Getestet in einer unsichtbaren Sway-Instanz mit kanshi 1.9 (2026-12-16): Nach dem gescheiterten Profil behielt die Ausgabe die Position aus der Sway-Konfiguration. Dass die Überlappung die schwarzen Menüs verursacht hat, ist aus dem Verlauf erschlossen, nicht eigens getestet. Die Schreibweise der Position ist am Quelltext von kanshi und Sway geprüft (2026-12-27), die Fehlermeldung stammt aus der Altnotiz.

## Verbindungen

- [[kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres]] – wann der Rückfall auf die Sway-Werte eintritt
- [[Monitorpositionen in Sway rechnen in logischen Pixeln]] – wie man die Positionen richtig ausrechnet, wo immer sie stehen
- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – wo die eigenen `output`-Zeilen liegen

## Quellen

- Eigener Test und eigene Beobachtung, 2026-12-16
- Handbuchseite [kanshi(5)](https://gitlab.freedesktop.org/emersion/kanshi/-/blob/master/doc/kanshi.5.scd), Eintrag `position`; Quelltext `config.c` (`parse_position`)
- Sway-Quelltext: [`sway/commands/output/position.c`](https://github.com/swaywm/sway/blob/master/sway/commands/output/position.c), Stand 2026-12-27
