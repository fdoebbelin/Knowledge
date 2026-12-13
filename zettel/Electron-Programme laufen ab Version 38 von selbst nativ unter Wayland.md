---
id: 202612130903
title: Electron-Programme laufen ab Version 38 von selbst nativ unter Wayland
type: zettel
tags:
  - linux/wayland
created: 2026-12-13
---

Viele Desktop-Programme beruhen auf Electron, bringen also einen Chromium-Browser mit. Lange liefen sie unter Wayland über die Zwischenschicht XWayland, wenn man nicht nachhalf. Dafür kursieren zwei Rezepte: der Startparameter `--ozone-platform=wayland` und die Umgebungsvariable `ELECTRON_OZONE_PLATFORM_HINT`.

**Ab Electron 38 ist beides nicht mehr nötig.** Der Parameter `--ozone-platform` steht von Haus aus auf `auto`. In einer Wayland-Sitzung, erkennbar an `XDG_SESSION_TYPE=wayland`, startet das Programm nativ. Die Umgebungsvariable wurde entfernt, sie zu setzen hat keine Wirkung mehr.

Wer umgekehrt X11 braucht, erzwingt es beim Start:

```bash
programm --ozone-platform=x11
```

## Was das für Anleitungen heißt

Entscheidend ist nicht die Version des Programms, sondern die Version von **Electron darin**. Ältere Anleitungen mit der Umgebungsvariablen gelten nur für Programme mit Electron 37 und älter.

Im Flatpak muss zusätzlich der Wayland-Socket freigegeben sein, sonst hilft die Automatik nicht.

## Verbindungen

- [[Ein Flatpak-Programm braucht für Wayland den passenden Socket]] – die Voraussetzung in der Sandbox
- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – so prüft man, ob es geklappt hat, und warum eine Fensterregel nach einem Update ausfallen kann

## Quellen

- Electron: [Breaking Changes](https://www.electronjs.org/docs/latest/breaking-changes), Abschnitt 38.0
