---
id: 202611291729
title: UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte
type: zettel
tags:
  - linux/boot
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Ein UEFI-Booteintrag ist keine Datei auf der Platte. Er ist eine Variable im **nichtflüchtigen Speicher des Mainboards** (NVRAM): Einträge wie `Boot0000` und `Boot0001`, dazu die Reihenfolge `BootOrder`. Ein Eintrag zeigt auf eine `.efi`-Datei in der **EFI-Systempartition** (ESP) einer Platte, einer FAT-Partition.

```text
Firmware → NVRAM: BootOrder, Boot0000 … → ESP: \EFI\<Hersteller>\<loader>.efi → Betriebssystem
```

## Was daraus folgt

- Baut man die Platte in einen anderen Rechner, **nimmt sie ihre Booteinträge nicht mit**.
- Löscht man einen Eintrag, bleiben die Startdateien auf der Platte erhalten.
- Die Einträge eines anderen Rechners lassen sich vom eigenen aus nicht reparieren.
- Im **Legacy-Modus** gibt es solche Einträge nicht. Dort legt man nur eine Reihenfolge der Laufwerke fest, und die Firmware führt den Bootcode am Anfang der Platte aus.

Unter Linux im UEFI-Modus zeigt `efibootmgr -v` die Einträge. Jeder nennt die Partition anhand ihrer Kennung und darin den Pfad der Startdatei.

## Verbindungen

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – wann es die Einträge überhaupt gibt
- [[Der Fallback-Pfad startet eine Platte auch ohne Booteintrag]] – der Ausweg, wenn der Eintrag fehlt
- [[Mit BootNext testet man einen Booteintrag gefahrlos]] – wie man Einträge ändert

## Quellen

- [efibootmgr](https://github.com/rhboot/efibootmgr)
- Debian-Handbuchseite: [efibootmgr(8)](https://manpages.debian.org/trixie/efibootmgr/efibootmgr.8.en.html)
