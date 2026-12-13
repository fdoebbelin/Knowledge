---
id: 202612130904
title: Ein Flatpak-Programm braucht für Wayland den passenden Socket
type: zettel
tags:
  - linux/flatpak
  - linux/wayland
created: 2026-12-13
---

Ein Programm im Flatpak sieht nur, was ihm ausdrücklich erlaubt ist. Das gilt auch für die Bildschirmausgabe: Der Zugang zum Anzeigeserver ist ein **Socket**, und jeder hat seine eigene Freigabe.

| Freigabe | Bedeutung |
|---|---|
| `wayland` | Fenster über Wayland anzeigen |
| `x11` | Fenster über X11 anzeigen |
| `fallback-x11` | X11 nur, wenn Wayland nicht verfügbar ist |

Für Programme, die Wayland beherrschen, empfiehlt die Dokumentation `wayland` zusammen mit `fallback-x11`. So laufen sie in beiden Arten von Sitzungen.

## Woran man eine fehlende Freigabe erkennt

Fehlt `wayland`, gibt es zwei typische Bilder:

- Das Programm läuft, aber über XWayland.
- Man erzwingt Wayland beim Start, und es erscheint **gar kein Fenster**. Das Programm findet dann keinen Anzeigeserver.

Das zweite Bild wurde bei einer Electron-App auf Fedora Sway Atomic beobachtet. Mit der Freigabe erschien das Fenster.

## Nachsehen und ändern

```bash
flatpak info --show-permissions <app-id>
flatpak override --user --socket=wayland <app-id>
flatpak override --user --show <app-id>      # nur die eigenen Änderungen
```

Vor dem Ändern lohnt der erste Befehl: Viele Pakete setzen die Freigabe inzwischen selbst, dann ist eine eigene überflüssig.

## Verbindungen

- [[Toolbx ist keine Sandbox]] – der Gegensatz: dort darf ein Programm alles, was der Benutzer darf
- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – dieselbe Unterscheidung wie bei `--user`
- [[Electron-Programme laufen ab Version 38 von selbst nativ unter Wayland]] – die zweite Voraussetzung neben dem Socket

## Quellen

- Flatpak-Dokumentation: [Sandbox Permissions](https://docs.flatpak.org/en/latest/sandbox-permissions.html)
- Eigene Beobachtung, November 2026
