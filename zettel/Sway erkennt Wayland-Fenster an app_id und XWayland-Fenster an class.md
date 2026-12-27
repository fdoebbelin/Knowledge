---
id: 202612130901
title: Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class
type: zettel
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-13
---

Eine Fensterregel in Sway braucht ein Merkmal, an dem sie das Fenster erkennt. Welches das ist, hängt davon ab, wie das Programm läuft:

| Programm läuft | Merkmal |
|---|---|
| nativ unter Wayland | `app_id` |
| als X11-Programm über XWayland | `class` |

Ein Fenster hat nur eines von beiden. Eine Regel mit dem falschen Merkmal bleibt ohne Fehlermeldung wirkungslos.

Was gerade gilt, zeigt der Fensterbaum, während das Programm läuft:

```bash
swaymsg -t get_tree | grep -E '"(app_id|class)"'
```

Nebenbei erfährt man so, ob ein Programm überhaupt nativ unter Wayland läuft.

## Praktisch

Dasselbe Programm kann nach einem Update das Merkmal wechseln. Deshalb setzt man beide Zeilen:

```text
for_window [app_id="obsidian"] floating enable
for_window [class="obsidian"] floating enable
```

`for_window` wirkt, wenn ein Fenster erscheint oder sich sein Titel ändert. Bei einem schon offenen Programm, dessen Titel gleich bleibt, greift eine neue Regel deshalb erst nach einem Neustart des Programms.

Nach dem Fenstertitel (`title`) sollte man nicht allgemein filtern: Ein Browser-Tab, in dessen Titel dasselbe Wort vorkommt, wäre ebenfalls betroffen.

Auch `window_type` hilft bei Wayland-Programmen nicht. Das Kriterium unterscheidet etwa `normal` und `dialog`, gilt laut Handbuch aber nur für X11-Programme unter XWayland. Ein Dialog eines nativen Wayland-Programms trifft es nie.

Der Wechsel von `class` zu `app_id` wurde auf Fedora Sway Atomic beobachtet. Die Regeln selbst sind dort nicht abschließend bestätigt.

## Verbindungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – wo die Datei mit der Regel hingehört
- [[Ein Flatpak-Programm braucht für Wayland den passenden Socket]] – ein Grund, warum ein Programm über XWayland läuft
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – was sich mit Regeln nicht erreichen lässt
- [[Eine Sway-Fensterregel greift auch, wenn der Titel sich später ändert]] – was passiert, wenn der Titel erst später passt
- [[Sway-Kriterien sind reguläre Ausdrücke und treffen auch Teile]] – warum `app_id="obsidian"` auch `md.obsidian.Obsidian` trifft

## Quellen

- Sway-Handbuch: [sway(5)](https://github.com/swaywm/sway/blob/master/sway/sway.5.scd), Abschnitt „Criteria“
- Eigene Beobachtung, November 2026
