---
id: 202612271148
title: Fensterknöpfe zeichnet unter Sway das Programm selbst
type: zettel
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-27
herkunft: 02-Tech/Linux/Fedora/Fensterdekorationen ausblenden.md
---

Die Titelleiste, die Sway um ein Fenster legt, zeigt nur den Titel. Knöpfe zum Minimieren, Maximieren oder Schließen hat sie nicht, denn ein Kachel-Compositor braucht sie nicht. Sieht man solche Knöpfe trotzdem, hat sie das **Programm selbst** gezeichnet. Das nennt man *client-side decorations* (CSD), im Unterschied zu den *server-side decorations* (SSD) des Compositors.

Deshalb gibt es in Sway keine Einstellung, die diese Knöpfe entfernt. Man muss sie in jedem Programm oder Toolkit einzeln abschalten.

## GTK-Programme

GTK 3 und GTK 4 lesen unter Wayland die Einstellung `button-layout`. Vor dem Doppelpunkt stehen die Knöpfe für links, dahinter die für rechts. Ein Doppelpunkt allein heißt: keine Knöpfe.

```bash
gsettings set org.gnome.desktop.wm.preferences button-layout ":"
```

Die Kopfleiste des Programms bleibt, nur die Knöpfe verschwinden. Die Vorgabe ist `menu:minimize,maximize,close`.

## Andere Programme

- **Obsidian** hat laut Altnotiz unter *Einstellungen → Erscheinungsbild* einen *Fensterrahmen-Stil*. Mit `Nativ` überlässt es den Rahmen dem Compositor. Unter Sway erscheint dann dessen Titelleiste statt der eigenen mit Knöpfen.
- **Vivaldi** zeichnet die Knöpfe als Teil seiner Tableiste. Laut Altnotiz gibt es dafür keinen Schalter, nur inoffizielle CSS-Anpassungen der Oberfläche.

Beide Angaben sind nicht an einer Dokumentation geprüft. Die Hilfeseiten von Obsidian und Vivaldi waren am 2026-12-27 dazu nicht abrufbar.

Die GTK-Einstellung ist am Quelltext von GTK 3.24 und GTK 4 geprüft, nicht unter Sway ausprobiert.

## Verbindungen

- [[In Sway gehört die Titelleiste zum Rahmen]] – die Leiste, die Sway selbst zeichnet, und wie man sie abschaltet
- [[Electron-Programme laufen ab Version 38 von selbst nativ unter Wayland]] – Obsidian ist ein Electron-Programm

## Quellen

- GTK-Quelltext: `gtk/gtksettings.c` (Eigenschaft `gtk-decoration-layout`), `gdk/wayland/gdkdisplay-wayland.c` (GTK 4) und `gdk/wayland/gdkscreen-wayland.c` (GTK 3.24), Stand 2026-12-27
