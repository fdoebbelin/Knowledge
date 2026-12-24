---
id: 202612161113
title: Jeder Windows-Startfehler gehört zu einem Glied der Bootkette
type: zettel
tags:
  - windows
  - linux/boot
created: 2026-12-16
---

Ein Windows auf einer GPT-Platte startet im UEFI-Modus über vier Glieder. Jedes kann für sich ausfallen, und jedes verrät sich durch ein anderes Fehlerbild:

```text
① Booteintrag im NVRAM → ② bootmgfw.efi (EFI-Partition) → ③ BCD (EFI-Partition) → ④ winload.efi (Laufwerk C:)
```

| Glied | was es tut |
|---|---|
| ① Booteintrag | liegt im Mainboard und sagt, **wo** der Windows Boot Manager liegt |
| ② Boot Manager | `\EFI\Microsoft\Boot\bootmgfw.efi` auf der EFI-Partition |
| ③ BCD | die Startkonfiguration daneben; sagt, **was** der Boot Manager startet, über die Kennungen der Partitionen |
| ④ winload | lädt Windows von `C:` |

Darunter liegt die Partitionstabelle: Sie legt fest, wo die Partitionen liegen und welche Kennungen sie haben.

## Fehlerbilder

| Meldung | wahrscheinliche Ursache | Abhilfe |
|---|---|---|
| „kein bootfähiges Medium“ | Der PC startet im Legacy-Modus, oder die Tabelle ist leer | Firmware auf UEFI stellen; Tabelle prüfen |
| kein Windows-Eintrag im Bootmenü | Platte nicht erkannt, oder die Firmware sucht nur nach Legacy-Bootcode | SATA-Einstellungen und CSM prüfen |
| 0xc0000225 oder 0xc000000e, „ein erforderliches Gerät ist nicht verbunden“ | die BCD verweist auf Partitionen, die es so nicht mehr gibt | BCD mit `bcdboot` neu schreiben |
| `INACCESSIBLE_BOOT_DEVICE` | Windows findet sein Laufwerk nicht, etwa am USB-Adapter oder bei geändertem SATA-Modus | intern anschließen, SATA-Modus AHCI |
| Secure Boot Violation | ein nicht signierter Bootloader | Secure Boot aus oder signierten Loader nutzen |

Die Faustregel: Erscheint schon der blaue Bildschirm „Wiederherstellung“, laufen ① und ②. Dann ist ein neuer Booteintrag die falsche Baustelle.

Die Zuordnung stammt aus dem Rettungseinsatz vom 2026-11-16 und dem dazu entstandenen Arbeitsblatt [[Booteintraege-BIOS-UEFI-Setup.pdf]]. Beobachtet wurden dort „kein bootfähiges Medium“, 0xc0000225 und `INACCESSIBLE_BOOT_DEVICE` (am USB-Adapter); die übrigen Zeilen sind nicht nachgestellt.

## Verbindungen

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – das erste Glied
- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – die häufigste Ursache für „kein bootfähiges Medium“
- [[Eine neu geschriebene GPT bekommt neue Partitions-GUIDs, und Windows bricht mit 0xc0000225 ab]] – ein Fehler im dritten Glied
- [[bcdboot baut den Windows-Start aus WinPE neu auf]] – die Reparatur von ② und ③
- [[Windows mit VBS startet unter QEMU 11 nicht, wenn die VM CET sieht]] – ein Startfehler in einer VM, bei dem alle vier Glieder in Ordnung sind

## Quellen

- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
