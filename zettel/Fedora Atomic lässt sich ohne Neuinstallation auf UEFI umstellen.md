---
id: 202611291733
title: Fedora Atomic lässt sich ohne Neuinstallation auf UEFI umstellen
type: zettel
tags:
  - linux/boot
  - linux/atomic
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/02-Legacy-zu-UEFI bei Fedora Atomic.md
status: entwurf
---

Einem im Legacy-Modus installierten Fedora Atomic fehlt für UEFI vor allem die **EFI-Systempartition** (ESP). Man legt sie nachträglich an, kopiert die signierten Startdateien aus dem System-Image hinein und übergibt sie an **bootupd**, das Werkzeug für Bootloader-Updates.

> **Entwurf, nicht auf echter Hardware durchgeführt.** Geprüft wurde der Ablauf nur mit Testplatten und am Quellcode von bootupd 0.3.2 (Oktober 2026). Er ändert Partitionen. Vorher gehört eine geprüfte Sicherung auf einen anderen Datenträger. Pfade und Verhalten können in anderen Versionen anders sein.

## Voraussetzungen

Partitionstabelle GPT mit einer „BIOS boot“-Partition, keine Verschlüsselung, ein gesundes Dateisystem, `sudo bootupctl status` zeigt die Komponenten, und unter `/usr/lib/efi/` liegen `shim` und `grub2`. Fehlt etwas davon, ist eine Neuinstallation der bessere Weg.

## Ablauf

1. **Firmware auf den gemischten Modus** stellen. So bleibt das alte System startbar, bis UEFI funktioniert.
2. **Im Live-System** (über „UEFI:“ gestartet) die große Partition **nur am Ende** verkleinern, etwa um 1 GiB, und dort eine FAT32-Partition mit der Markierung `esp` anlegen. Den Anfang nicht verschieben. Die „BIOS boot“-Partition bleibt.
3. **Im installierten System** die ESP befüllen (`sdXN` ist die neue Partition):

```bash
sudo mkdir -p /run/esp && sudo mount /dev/sdXN /run/esp
sudo cp -r /usr/lib/efi/shim/*/EFI  /run/esp/
sudo cp -r /usr/lib/efi/grub2/*/EFI /run/esp/
sudo cp /usr/lib/bootupd/grub2-static/grub-static-efi.cfg /run/esp/EFI/fedora/grub.cfg
sudo cp /boot/grub2/bootuuid.cfg /run/esp/EFI/fedora/
sudo umount /run/esp
```

4. Im Bootmenü die Platte mit „UEFI:“ wählen. Sie startet über den Fallback-Pfad, von dort aus wird der Eintrag „Fedora“ angelegt. Danach:

```bash
sudo bootupctl adopt-and-update
sudo bootupctl status
efibootmgr -v
```

5. **Erst nach einem erfolgreichen UEFI-Start** die Firmware auf reines UEFI stellen.

Schritt 3 ist nötig, weil `adopt-and-update` in Version 0.3.2 nach Prüfung des Quellcodes nur Dateien aktualisiert, die schon in der ESP liegen.

## Arbeitsblätter

- [[Legacy-zu-UEFI-Vorpruefung.pdf]] – vier Seiten: welche Befunde für den Umbau sprechen und welche für eine Neuinstallation
- [[uefi-pruefung.sh]] – sammelt alle Prüfpunkte in eine Textdatei mit Mainboard und Rechnername im Namen; liest nur und bricht in einer Toolbx ab
- [[Schritt-3-ESP-anlegen.pdf]] – Schritt 2 oben als Arbeitsblatt mit GParted, für einen PC mit ASUS P8B75-V

Die Blätter sind für Schulungs-PCs entstanden und in der Ich-Form an den Teilnehmer gerichtet („schick mir die Ausgabe“).

## Verbindungen

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – warum die Firmware zuletzt umgestellt wird
- [[Der Fallback-Pfad startet eine Platte auch ohne Booteintrag]] – der erste Start im neuen Modus
- [[Ein beschädigtes btrfs prüft man zuerst nur lesend]] – wenn sich die Partition nicht verkleinern lässt
- [[Die CSM-Einstellung entscheidet, ob die Firmware auf Platten nach UEFI-Startdateien sucht]] – die Einstellungen für den gemischten Modus

## Quellen

- [bootupd](https://github.com/coreos/bootupd)
- bootupd: [bootupctl.rs](https://github.com/coreos/bootupd/blob/main/src/cli/bootupctl.rs)
