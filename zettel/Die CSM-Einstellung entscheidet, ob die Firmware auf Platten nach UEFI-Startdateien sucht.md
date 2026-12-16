---
id: 202612161118
title: Die CSM-Einstellung entscheidet, ob die Firmware auf Platten nach UEFI-Startdateien sucht
type: zettel
tags:
  - linux/boot
  - hardware
created: 2026-12-16
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Das **CSM** (Compatibility Support Module) ist der Teil einer UEFI-Firmware, der alte Systeme im Legacy-Modus startet. Wie es eingestellt ist, entscheidet, welche Systeme ein PC überhaupt starten kann:

| Einstellung | im Legacy-Modus installiertes System | UEFI-Windows, UEFI-Linux |
|---|---|---|
| nur Legacy | startet | startet nicht („kein bootfähiges Medium“) |
| gemischt, UEFI zuerst | startet | startet |
| nur UEFI (CSM aus) | startet nicht | startet |

Steht die Firmware auf „nur Legacy“, sucht sie auf den Platten gar nicht nach UEFI-Startdateien. Dann fehlt im Bootmenü auch der Eintrag „Windows Boot Manager“, obwohl die Platte in Ordnung ist.

## Beispiel ASUS P8B75 (BIOS 1601/1701)

Setup mit Entf, dann F7, Reiter Boot:

| Menüpunkt | gemischter Modus | nur UEFI |
|---|---|---|
| CSM → Launch CSM | Enabled | Disabled |
| CSM → Boot Devices Control | UEFI and Legacy OpROM | UEFI only |
| CSM → Boot from Storage Devices | Both, UEFI first | – |
| Secure Boot → OS Type | Other OS (Secure Boot aus) | Windows UEFI mode (Secure Boot an) |

Bei anderen Herstellern heißen die Punkte anders, etwa „UEFI/Legacy Boot“ (Lenovo), „Boot List Option“ (Dell) oder „Legacy Support“ (HP Business). Diese Namen stammen aus eigener Notiz und sind nicht geprüft.

## Reihenfolge beim Umstellen

Vor dem Wechsel auf „nur UEFI“ prüft man, ob **jedes** System im PC eine EFI-Partition hat. Wer ein System von Legacy auf UEFI umbaut, lässt den gemischten Modus stehen, bis der erste UEFI-Start gelungen ist. Secure Boot verlangt meist „nur UEFI“.

Die ASUS-Menüs stammen aus den Arbeitsblättern für die Schulungs-PCs (Oktober und November 2026); der gemischte Modus war am P8B75 im Einsatz.

## Verbindungen

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – was der gemischte Modus beim Start bedeutet
- [[Setup und Bootmenü erreicht man je Hersteller mit einer anderen Taste]] – wie man ins Setup kommt
- [[Fedora Atomic lässt sich ohne Neuinstallation auf UEFI umstellen]] – ein Umbau, bei dem die Reihenfolge zählt
- [[Jeder Windows-Startfehler gehört zu einem Glied der Bootkette]] – „kein bootfähiges Medium“ als Fehlerbild

## Quellen

- Eigene Notiz, Oktober 2026; Arbeitsblatt [[Booteintraege-BIOS-UEFI-Setup.pdf]]
