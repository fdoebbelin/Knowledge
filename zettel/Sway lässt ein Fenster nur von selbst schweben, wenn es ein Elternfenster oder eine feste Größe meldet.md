---
id: 202612271239
title: Sway lässt ein Fenster nur von selbst schweben, wenn es ein Elternfenster oder eine feste Größe meldet
type: zettel
tags:
  - linux/sway
created: 2026-12-27
---

Sway kachelt jedes neue Fenster, außer es spricht etwas dagegen. Bei einem nativen Wayland-Programm entscheidet Sway das an zwei Angaben, die das Programm selbst mitschickt:

- **Elternfenster:** Gehört das Fenster zu einem anderen Fenster, etwa als Dialog, schwebt es.
- **Feste Größe:** Sind Mindest- und Höchstmaß in Breite oder Höhe gleich, kann das Fenster nicht sinnvoll kacheln und schwebt ebenfalls.

Mehr prüft Sway nicht. Ein Fenster, das weder ein Elternfenster nennt noch eine feste Größe meldet, kommt als gleichrangige Kachel in den Baum. Das betrifft zum Beispiel zusätzliche Hauptfenster für ausgelagerte Notizen oder Tabs: Für Sway sind sie gewöhnliche Fenster, auch wenn sie für den Benutzer zum ersten gehören.

Abhilfe schafft nur eine eigene Regel mit `for_window … floating enable`. Ob ein Fenster gerade schwebt, zeigt der Fensterbaum: Schwebende Fenster haben dort den Typ `floating_con`, gekachelte `con`. Das Feld `shell` sagt, ob es ein Wayland-Fenster (`xdg_shell`) oder ein XWayland-Fenster ist.

```bash
swaymsg -t get_tree | jq -r '.. | select(.pid?) | "\(.type) \(.shell) \(.app_id) \(.name)"'
```

Für XWayland-Fenster gelten andere Merkmale. Die Bedingung ist am Quelltext von Sway geprüft (`sway/desktop/xdg_shell.c`, Funktion `wants_floating`), nicht an einem Programm ausprobiert.

## Verbindungen

- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – das Merkmal für die eigene Regel
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – Dialoge, die gar kein eigenes Fenster sind
- [[stacking stapelt die Titelleisten untereinander, tabbed legt sie nebeneinander]] – die andere Art, viele Fenster unterzubringen

## Quellen

- Sway-Quelltext: [`sway/desktop/xdg_shell.c`](https://github.com/swaywm/sway/blob/master/sway/desktop/xdg_shell.c)
- Sway-Handbuch: [sway-ipc(7)](https://github.com/swaywm/sway/blob/master/sway/sway-ipc.7.scd), Felder `type` und `shell`
