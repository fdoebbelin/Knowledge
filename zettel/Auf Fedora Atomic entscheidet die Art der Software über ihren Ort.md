---
id: 202611291843
title: Auf Fedora Atomic entscheidet die Art der Software über ihren Ort
type: zettel
tags:
  - linux/atomic
created: 2026-11-29
herkunft:
  - 02-Tech/Linux/Fedora/00 Werkzeuge ins HOME-Verzeichnis installieren.md
  - 02-Tech/Linux/Fedora/Fedora Sway Atomic.md
---

Auf einem image-basierten System lautet die erste Frage nicht „wie installiere ich das?“, sondern „**wohin gehört es?**“.

| Art der Software | Ort | warum |
|---|---|---|
| Programm mit grafischer Oberfläche | **Flatpak** | eigene Updates, unabhängig vom System, mit begrenzten Rechten |
| einzelnes, statisch gelinktes Programm | **Home**, etwa `~/.local/bin` | gilt auf dem Host und in jedem Toolbx-Container |
| Compiler, Entwicklungspakete, Sprachserver | **Toolbx-Container** | brauchen Systembibliotheken und ein beschreibbares `/usr` |
| muss beim Start da sein, etwa Treiber | **Basisabbild** | Teil des Systems selbst |

Die Faustregel für Entwicklung: **das Werkzeug ins Home, seine Abhängigkeiten in den Container.** Ein Editor aus einer einzelnen Programmdatei kommt ins Home, sein Sprachserver mit Toolchain in den Container.

## Homebrew

Auch Homebrew kommt ohne Layering aus. Es installiert aber nach `/home/linuxbrew`, außerhalb des eigenen Home-Verzeichnisses. In einem Toolbx-Container stehen diese Programme deshalb nicht zur Verfügung.

## Layering

Pakete mit `rpm-ostree install` über das Abbild zu legen, gehört nicht zum Standardablauf. Wo es sich nicht vermeiden lässt, ist es eine bewusste Ausnahme, die man wieder zurücknehmen kann.

## Verbindungen

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – warum sich die Frage so stellt
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – die Regel, auf der die Aufteilung beruht
- [[Statisch gelinkte musl-Binaries sind unabhängig von der glibc-Version]] – welche Programme ins Home passen
- [[Versionsverzeichnis und Symlink machen Updates umkehrbar]] – wie man sie dort pflegt
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – ein Fall für die Ausnahme

## Quellen

- rpm-ostree: [Übersicht](https://coreos.github.io/rpm-ostree/)
