---
id: 202612161051
title: Monitorpositionen in Sway rechnen in logischen Pixeln
type: zettel
tags:
  - linux/sway
created: 2026-12-16
---

Ein skalierter Monitor belegt auf der gemeinsamen Arbeitsfläche weniger Platz, als seine Auflösung sagt. Positionen in Sway und kanshi beziehen sich auf diese Fläche, also auf **logische Pixel**:

```text
logische Breite = Auflösung / Skalierung
```

Ein Laptop-Panel mit 1920×1080 und Skalierung 1.5 belegt logisch nur 1280×720.

## Beispiel: Monitor oben, Laptop mittig darunter

Ein externer Monitor mit 2560×1080 und Skalierung 1 steht über einem Laptop mit 1920×1080 und Skalierung 1.5:

| Ausgabe | logische Größe | Position |
|---|---|---|
| Monitor | 2560×1080 | `0,0` |
| Laptop | 1280×720 | `640,1080` |

- Die `y`-Position des Laptops ist die Höhe des Monitors: 1080.
- Mittig heißt: (2560 − 1280) / 2 = 640.

Wer mit 1920 statt 1280 rechnet, setzt das Panel 320 Pixel zu weit nach links. Die Maus wechselt dann an der falschen Stelle zwischen den Bildschirmen, denn sie kann nur zwischen direkt angrenzenden Ausgaben wandern.

Die tatsächliche logische Fläche zeigt Sway als `rect` jeder Ausgabe:

```bash
swaymsg -t get_outputs | grep -A4 '"rect"'
```

Geht die Teilung nicht glatt auf, rundet Sway ab: 1280×720 mit Skalierung 1.5 ergibt 853×480.

Die Handbuchseite `sway-output(5)` sagt zu `position` ausdrücklich, dass die Skalierung beim Positionieren zu berücksichtigen ist. Getestet mit Sway 1.11 in einer unsichtbaren Instanz (2026-12-16).

## Verbindungen

- [[Monitorpositionen gehören entweder in kanshi oder in die Sway-Konfiguration]] – an welcher Stelle die Positionen stehen sollten
- [[kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres]] – wann die Positionen aus kanshi überhaupt gelten

## Quellen

- Handbuchseite `sway-output(5)`, Abschnitt zu `position`
- Eigener Test, 2026-12-16
