---
id: 202612130905
title: Sway und Wayland
type: struktur
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-13
---

Wie man Sway einrichtet, Monitore anordnet, einzelne Fenster gezielt anspricht und dafür sorgt, dass Programme nativ unter Wayland laufen. Zuerst die eigene Konfiguration und die Monitore, dann die Fensterregeln. Greift eine Regel nicht, liegt es oft daran, wie das Programm läuft; davon handelt der letzte Abschnitt.

## Einstellungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – wo die eigenen Dateien liegen und welche gewinnt
- [[In Sway gehört die Titelleiste zum Rahmen]] – Titelleisten ausblenden, ohne den Rahmen zu verlieren
- [[Fensterknöpfe zeichnet unter Sway das Programm selbst]] – Knöpfe, die keine Sway-Einstellung entfernt
- [[Eine Sway-Variable muss vor der Tastenbelegung gesetzt sein]] – warum ein zweites `set` die Tastenbelegung nicht ändert
- [[Sway führt exec-Befehle mit sh aus, nicht mit der eigenen Shell]] – welche Syntax hinter `exec` gilt
- [[Umgebungsvariablen für die Sway-Sitzung gehören in environment.d]] – Variablen, die für alle in Sway gestarteten Programme gelten
- [[Der Display-Manager bestimmt mit, welchen PATH die Sitzung bekommt]] – warum Programme nach dem Wechsel des Anmeldebildschirms fehlen
- [[Monitornamen in Sway und kanshi enthalten die Seriennummer]] – was man vor dem Veröffentlichen der Konfiguration schwärzt

## Monitore

- [[Welcher Anschluss zu welchem Monitor gehört, zeigt kurzes Abschalten]] – der erste Schritt vor jeder Anordnung
- [[kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres]] – wie kanshi je nach angeschlossenen Geräten ein Profil wählt und was beim Scheitern passiert
- [[Monitorpositionen gehören entweder in kanshi oder in die Sway-Konfiguration]] – warum doppelte Angaben erst im Fehlerfall auffallen
- [[Monitorpositionen in Sway rechnen in logischen Pixeln]] – Positionen ausrechnen, wenn ein Monitor skaliert ist
- [[Der Anmeldebildschirm kennt die Einstellungen der Sitzung nicht]] – warum die Anordnung dort noch einmal nötig ist

## Fenster anordnen

- [[Ein Split in Sway gilt erst für das nächste Fenster]] – warum `splith` allein nichts sichtbar ändert
- [[stacking stapelt die Titelleisten untereinander, tabbed legt sie nebeneinander]] – viele Fenster in einem Container, nur eines sichtbar

## Fensterregeln

- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – das Merkmal, an dem eine Regel ihr Fenster findet
- [[Sway-Kriterien sind reguläre Ausdrücke und treffen auch Teile]] – warum eine kurze Regel mehr trifft als gedacht und wie man sie verankert
- [[Eine Sway-Fensterregel greift auch, wenn der Titel sich später ändert]] – Fenster, die ihren Namen erst nach dem Erscheinen bekommen
- [[Sway lässt ein Fenster nur von selbst schweben, wenn es ein Elternfenster oder eine feste Größe meldet]] – warum zusätzliche Fenster eines Programms kacheln
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – warum manche Dialoge für keine Regel erreichbar sind
- [[Sway-Regeln lassen sich in einer zweiten, unsichtbaren Sway-Instanz testen]] – Regeln und Profile ausprobieren, ohne die eigene Sitzung anzufassen

## Programme nativ unter Wayland

- [[Electron-Programme laufen ab Version 38 von selbst nativ unter Wayland]] – welche älteren Rezepte überholt sind
- [[Ein Flatpak-Programm braucht für Wayland den passenden Socket]] – die Freigabe, ohne die es in der Sandbox nicht geht
