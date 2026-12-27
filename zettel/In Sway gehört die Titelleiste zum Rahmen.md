---
id: 202612130902
title: In Sway gehört die Titelleiste zum Rahmen
type: zettel
tags:
  - linux/sway
created: 2026-12-13
---

Wer in Sway die Titelleiste loswerden will, sucht vergeblich nach einer Einstellung dafür. Sie ist Teil der **Rahmenart**:

| Rahmenart | Rahmen | Titelleiste |
|---|---|---|
| `normal` (Vorgabe) | ja | ja |
| `pixel` | ja | nein |
| `none` | nein | nein |
| `csd` | zeichnet das Programm selbst | zeichnet das Programm selbst |

`csd` steht für *client-side decorations*. Diese Art lässt sich mit `border` für ein einzelnes Fenster setzen, aber nicht als Vorgabe.

Ohne Titelleisten, aber mit einem schmalen Rahmen:

```text
default_border pixel 2
default_floating_border pixel 2
```

Die erste Zeile gilt für gekachelte Fenster, die zweite für schwebende. Den Rahmen ganz zu entfernen ist selten sinnvoll, denn an seiner Farbe erkennt man das aktive Fenster.

## Zwei Grenzen

- In den Anordnungen `tabbed` und `stacking` bleibt die Titelleiste bei jeder Rahmenart sichtbar. Dort dient sie als Reiter. Eine Ausnahme ist `hide_edge_borders --i3`: Damit verschwindet sie, wenn die Anordnung nur ein Fenster enthält.
- `default_floating_border` gilt nur für Fenster, die schon schwebend **entstehen**, nicht für solche, die es erst später werden. Ob eine Regel mit `for_window` dazu zählt, sagt das Handbuch nicht. Sicherer ist es, den Rahmen in die Regel zu schreiben:

```text
for_window [app_id="obsidian"] floating enable, border pixel 2
```

Nach einem Neuladen der Konfiguration gelten die Vorgaben nur für neue Fenster.

Nach dem Handbuch beschrieben, nicht selbst ausprobiert.

## Verbindungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – wo diese Zeilen hingehören
- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – das Merkmal in der Regel
- [[Fensterknöpfe zeichnet unter Sway das Programm selbst]] – Knöpfe, die trotz `pixel` oder `none` bleiben

## Quellen

- Sway-Handbuch: [sway(5)](https://github.com/swaywm/sway/blob/master/sway/sway.5.scd), Einträge `border`, `default_border`, `default_floating_border`, `hide_edge_borders`
