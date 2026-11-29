---
id: 202611291732
title: Der Fallback-Pfad startet eine Platte auch ohne Booteintrag
type: zettel
tags:
  - linux/boot
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Hat die UEFI-Firmware für eine Platte keinen Booteintrag, kann sie eine Datei an einem **festgelegten Ort** in der EFI-Systempartition starten. Auf 64-Bit-PCs (x86) ist das:

```text
\EFI\BOOT\BOOTX64.EFI
```

So starten Installations- und Live-Sticks auf einem Rechner, der sie noch nie gesehen hat. Auch eine Festplatte aus einem anderen PC lässt sich oft so starten. Im Bootmenü erscheint sie dann etwa als „UEFI: *Name der Platte*“.

## Wann das hilft

- Der Booteintrag ist gelöscht, oder die Platte ist in einen anderen Rechner umgezogen.
- Das Setup der Firmware kann keine eigenen Einträge anlegen und zeigt nur, was es selbst findet.

Bootloader legen deshalb oft eine Kopie an diesem Ort ab, `bootctl install` etwa eine von systemd-boot. Liegen mehrere Systeme auf einer ESP, kann es dort nur **eine** Datei geben.

Wie verlässlich eine Firmware den Pfad auf fest eingebauten Platten nutzt, ist von Gerät zu Gerät verschieden. Wer darauf angewiesen ist, probiert es aus und legt danach einen richtigen Eintrag an.

## Verbindungen

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – warum ein Eintrag beim Umzug fehlt
- [[Mit BootNext testet man einen Booteintrag gefahrlos]] – danach wieder einen Eintrag anlegen
- [[Fedora Atomic lässt sich ohne Neuinstallation auf UEFI umstellen]] – nutzt diesen Weg für den ersten UEFI-Start

## Quellen

- systemd-Handbuch: [bootctl](https://www.freedesktop.org/software/systemd/man/latest/bootctl.html)
