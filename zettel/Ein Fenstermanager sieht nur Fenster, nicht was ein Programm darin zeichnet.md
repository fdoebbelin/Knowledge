---
id: 202612130900
title: Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet
type: zettel
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-13
---

Was auf dem Bildschirm wie ein eigenes Fenster aussieht, muss keines sein. Ein Fenstermanager wie Sway verwaltet nur Fenster, die ein Programm beim Anzeigeserver **anmeldet**. Was das Programm innerhalb seines Fensters zeichnet, ist für ihn nur Bildinhalt.

Deutlich wird das bei Programmen auf Electron-Basis. Ihre Oberfläche ist eine Webseite, und ein Einstellungsdialog ist dort oft nur ein Element, das über dem Rest der Seite liegt. Eine Fensterregel, die diesen Dialog schwebend anordnen soll, kann nicht greifen: Es gibt kein Fenster, auf das sie passt.

## So findet man es heraus

Den Dialog öffnen und den Fensterbaum ansehen:

```bash
swaymsg -t get_tree | grep '"name"'
```

Kommt kein Eintrag hinzu, ist der Dialog Teil des Hauptfensters. Kommt einer hinzu, lässt er sich mit einer Regel ansprechen, bei gleichem `app_id` dann über den Titel.

Ein einfacher Test ohne Befehl: Lässt sich der Dialog nicht aus dem Programmfenster herausziehen, gehört er vermutlich zu dessen Inhalt.

Der Gedanke stammt aus der Fehlersuche an einer Electron-App und ist als Erklärung gemeint. An einer Dokumentation ist er nicht belegt.

## Verbindungen

- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – wie Regeln echte Fenster finden
- [[withGlobalTauri macht Tauri ohne Bundler nutzbar]] – auch bei Tauri ist die Oberfläche eine Webseite in einem Fenster
- [[Sway lässt ein Fenster nur von selbst schweben, wenn es ein Elternfenster oder eine feste Größe meldet]] – was Sway an einem echten Fenster erkennt

## Quellen

- Eigene Beobachtung, November 2026
