---
id: 202611291730
title: Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten
type: zettel
tags:
  - linux/boot
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Die Firmware startet ein System entweder im **UEFI-Modus** oder im **Legacy-Modus** (BIOS, CSM). Diese Entscheidung fällt beim Einschalten und gilt für den ganzen Start. Ein im Legacy-Modus geladener Bootloader kann kein UEFI-System nachladen und umgekehrt.

In einem gemischten Modus richtet es sich meist danach, welchen Eintrag man im Bootmenü wählt: Ein Stick erscheint dann doppelt, einmal mit dem Zusatz „UEFI:“ und einmal ohne.

## In Linux ablesen

```bash
[ -d /sys/firmware/efi ] && echo "UEFI" || echo "Legacy"
```

```nu
'/sys/firmware/efi' | path exists
```

Gibt es das Verzeichnis nicht, läuft das System im Legacy-Modus. `efibootmgr` kann dann keine Booteinträge lesen oder anlegen und meldet, dass EFI-Variablen nicht unterstützt werden. Man braucht ein im UEFI-Modus gestartetes System, etwa einen Live-Stick über den Eintrag mit „UEFI:“, oder das Setup der Firmware.

## Ein typischer Fall

Eine SSD mit Windows 11 meldete an einem PC „kein bootfähiges Medium“, startete in einer UEFI-VM aber bis zur Anmeldung. Der PC lief im Legacy-Modus und fand auf der GPT-Platte keinen passenden Bootcode.

Vor dem Umstellen auf reines UEFI gehört geprüft, ob **alle** Systeme im Rechner eine EFI-Systempartition haben. Ein im Legacy-Modus installiertes System startet sonst nicht mehr.

Ins Setup der Firmware gelangt man aus einem UEFI-System ohne Tastendruck mit `systemctl reboot --firmware-setup`.

## Verbindungen

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – was es nur im UEFI-Modus gibt
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – wie sich im Beispiel SSD und PC trennen ließen
- [[Fedora Atomic lässt sich ohne Neuinstallation auf UEFI umstellen]] – ein vorhandenes System in den anderen Modus bringen

## Quellen

- Linux-Kernel-Dokumentation: [efivarfs](https://docs.kernel.org/filesystems/efivarfs.html)
- systemd-Handbuch: [systemctl](https://www.freedesktop.org/software/systemd/man/latest/systemctl.html)
