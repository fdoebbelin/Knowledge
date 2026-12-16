---
id: 202612161117
title: Viele Consumer-Boards legen Booteinträge selbst an und können keine eigenen anlegen
type: zettel
tags:
  - linux/boot
  - hardware
created: 2026-12-16
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Business-Geräte und manche AMI-Firmwares haben im Setup einen Menüpunkt, mit dem man selbst einen Booteintrag anlegt: „Add Boot Option“, „Boot Option Add“, „Customized Boot“ (HP) oder „Boot from File“. Man gibt einen Namen ein, wählt die EFI-Partition und klickt sich zur `.efi`-Datei durch, etwa `EFI` → `Microsoft` → `Boot` → `bootmgfw.efi`.

Viele Consumer-Boards (ASUS, MSI, Gigabyte) können das **nicht**. Sie zeigen nur, was sie selbst finden.

## Beispiel ASUS P8B75 (AMI Aptio)

- Es gibt keinen Menüpunkt zum Hinzufügen oder Löschen.
- Findet die Firmware beim Start auf einer Platte `\EFI\Microsoft\Boot\bootmgfw.efi`, legt sie selbst den Eintrag „Windows Boot Manager (P#: Modell)“ an. `P#` ist der SATA-Anschluss.
- Fehlt die Platte, verschwindet ihr Eintrag beim nächsten Start von selbst.
- Gleich lautende Einträge unterscheidet man an Anschluss und Modell; im Zweifel klemmt man die andere Platte ab.

## Wenn das Setup nichts anlegen kann

- **Fallback-Pfad:** Liegt `\EFI\BOOT\BOOTX64.EFI` auf der EFI-Partition, erscheint die Platte als „UEFI: *Plattenname*“.
- **`efibootmgr`** aus einem Linux, das im UEFI-Modus läuft, etwa einem Live-Stick.
- **UEFI-Shell** mit `bcfg`.

Beobachtet am ASUS P8B75 im November 2026: Nach dem Neuschreiben der Startdateien erschien „Windows Boot Manager“ ohne eigenes Zutun. Die Angaben zu anderen Herstellern stammen aus eigener Notiz und sind nicht geprüft.

## Verbindungen

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – was die Firmware hier selbst verwaltet
- [[Der Fallback-Pfad startet eine Platte auch ohne Booteintrag]] – der erste Ausweg
- [[Mit BootNext testet man einen Booteintrag gefahrlos]] – Einträge mit `efibootmgr` anlegen
- [[Mit der UEFI-Shell und bcfg legt man Booteinträge ohne Betriebssystem an]] – der Ausweg ohne Betriebssystem
- [[bcdboot baut den Windows-Start aus WinPE neu auf]] – danach legte die Firmware den Eintrag selbst an

## Quellen

- Eigene Notiz, Oktober 2026; Arbeitsblatt [[Booteintraege-BIOS-UEFI-Setup.pdf]]
- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
