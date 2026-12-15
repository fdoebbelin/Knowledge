---
id: 202612130905
title: Sway und Wayland
type: struktur
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-13
---

Wie man Sway einrichtet, einzelne Fenster gezielt anspricht und dafür sorgt, dass Programme nativ unter Wayland laufen. Zuerst die eigene Konfiguration, dann die Fensterregeln. Greift eine Regel nicht, liegt es oft daran, wie das Programm läuft; davon handelt der letzte Abschnitt.

## Einstellungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – wo die eigenen Dateien liegen und welche gewinnt
- [[In Sway gehört die Titelleiste zum Rahmen]] – Titelleisten ausblenden, ohne den Rahmen zu verlieren
- [[Eine Sway-Variable muss vor der Tastenbelegung gesetzt sein]] – warum ein zweites `set` die Tastenbelegung nicht ändert
- [[Monitornamen in Sway und kanshi enthalten die Seriennummer]] – was man vor dem Veröffentlichen der Konfiguration schwärzt

## Fensterregeln

- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – das Merkmal, an dem eine Regel ihr Fenster findet
- [[Eine Sway-Fensterregel greift auch, wenn der Titel sich später ändert]] – Fenster, die ihren Namen erst nach dem Erscheinen bekommen
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – warum manche Dialoge für keine Regel erreichbar sind

## Programme nativ unter Wayland

- [[Electron-Programme laufen ab Version 38 von selbst nativ unter Wayland]] – welche älteren Rezepte überholt sind
- [[Ein Flatpak-Programm braucht für Wayland den passenden Socket]] – die Freigabe, ohne die es in der Sandbox nicht geht
