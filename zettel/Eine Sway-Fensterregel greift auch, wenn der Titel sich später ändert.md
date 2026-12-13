---
id: 202612132155
title: Eine Sway-Fensterregel greift auch, wenn der Titel sich später ändert
type: zettel
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-13
---

Eine Regel mit `for_window` wirkt nicht nur in dem Moment, in dem ein Fenster erscheint. Sway prüft sie erneut, wenn sich der Titel ändert. Passt er erst dann, wird der Befehl auch erst dann ausgeführt.

Das ist nötig, weil ein Fenster oft **ohne Titel** beginnt. In den Ereignissen von Sway steht beim Erscheinen noch kein Name, er folgt einen Augenblick später:

```text
new    (kein Titel)
title  'Test - Start'
```

Programme, die ihr Startfenster nur am Titel erkennen lassen, kann man deshalb trotzdem mit einer Regel erfassen:

```text
for_window [title="^Test - Start$"] move scratchpad
```

Getestet mit drei Fenstern:

| Fenster | Ergebnis |
|---|---|
| Titel „Test - Start“ von Anfang an | verschoben |
| Titel „Vorher“, nach zwei Sekunden „Test - Start“ | verschoben, sobald der Titel passt |
| Titel „Test - Start 2“ | bleibt |

## Praktisch

- Der Titel ist ein regulärer Ausdruck. `^` und `$` begrenzen ihn, sonst träfe die Regel auch das dritte Fenster.
- Die Kehrseite: Nimmt ein Fenster später zufällig einen passenden Titel an, trifft es die Regel ebenfalls. Sicherer ist es, zusätzlich `app_id` anzugeben.
- Ein Skript, das auf das Ereignis `new` wartet, darf sich nicht auf den Titel verlassen. Es muss auch `title` beachten.

Ein Fenster im Scratchpad ist unsichtbar, läuft aber weiter. Hervor holt man es in der Standardbelegung mit `$mod+minus`.

Getestet mit Sway 1.11.

## Verbindungen

- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – das Merkmal, das sicherer ist als der Titel
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – was keine Regel erreicht

## Quellen

- Sway-Handbuch: [sway(5)](https://github.com/swaywm/sway/blob/master/sway/sway.5.scd), Abschnitt „Criteria“
- Eigener Test, 2026-12-13
