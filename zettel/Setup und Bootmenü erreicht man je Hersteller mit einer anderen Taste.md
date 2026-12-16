---
id: 202612161116
title: Setup und Bootmenü erreicht man je Hersteller mit einer anderen Taste
type: zettel
tags:
  - linux/boot
  - hardware
created: 2026-12-16
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Die Firmware eines PCs hat zwei Eingänge: das **Setup**, in dem man Einstellungen ändert, und das **Einmal-Bootmenü**, in dem man nur für diesen Start ein Gerät wählt. Beide erreicht man mit einer Taste direkt nach dem Einschalten. Welche das ist, legt der Hersteller fest.

| Hersteller | Setup | Bootmenü |
|---|---|---|
| ASUS | Entf / F2 | F8 |
| Dell | F2 | F12 |
| HP | F10 (oder Esc → Menü) | F9 |
| Lenovo ThinkPad, ThinkCentre | F1 | F12 |
| Lenovo IdeaPad | F2 oder Novo-Taste | F12 |
| Fujitsu | F2 | F12 |
| Acer | F2 | F12 |
| MSI | Entf | F11 |
| Gigabyte | Entf | F12 |
| ASRock | F2 / Entf | F11 |

> **Aus eigener Notiz, nicht geprüft** – außer ASUS (P8B75, AMI Aptio): Entf, dann F7 für die erweiterte Ansicht; F8 für das Bootmenü. Belegungen können sich je Modell und Firmwareversion unterscheiden.

## Ohne Tastenrennen

Mit „Fast Boot“ reagiert die Firmware oft gar nicht mehr auf Tasten. Aus dem laufenden System kommt man trotzdem hinein:

- Linux, nur im UEFI-Modus: `systemctl reboot --firmware-setup`
- Windows: `shutdown /r /fw /t 0` oder „Erweiterter Start“ → „UEFI-Firmwareeinstellungen“

Im Bootmenü bedeutet der Zusatz „UEFI:“ vor einem Gerät, dass es im UEFI-Modus startet. Derselbe Stick ohne diesen Zusatz startet im Legacy-Modus.

## Verbindungen

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – warum der Zusatz „UEFI:“ im Bootmenü wichtig ist
- [[Die CSM-Einstellung entscheidet, ob die Firmware auf Platten nach UEFI-Startdateien sucht]] – was man im Setup dann einstellt

## Quellen

- systemd-Handbuch: [systemctl](https://www.freedesktop.org/software/systemd/man/latest/systemctl.html), Option `--firmware-setup`
- Eigene Notiz, Oktober 2026
