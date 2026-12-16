---
id: 202612161119
title: Mit der UEFI-Shell und bcfg legt man Booteinträge ohne Betriebssystem an
type: zettel
tags:
  - linux/boot
created: 2026-12-16
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

Die **UEFI-Shell** ist eine Kommandozeile, die direkt in der Firmware läuft, ohne Betriebssystem. Manche Firmware hat sie eingebaut („Launch EFI Shell from filesystem device“). Sonst legt man sie als `\EFI\BOOT\BOOTX64.EFI` auf einen FAT32-Stick und startet ihn über den Fallback-Pfad. Die Shell stammt aus dem Projekt EDK II, auf Linux-Distributionen meist in einem Paket wie `edk2-shell`.

Mit dem Befehl `bcfg` legt sie Booteinträge an, auch auf Mainboards, deren Setup das nicht kann:

```text
map -r                                   # Geräte neu einlesen, zeigt FS0:, FS1: …
fs0:                                     # auf Dateisystem 0 wechseln
ls \EFI\Microsoft\Boot\bootmgfw.efi      # die richtige EFI-Partition?

bcfg boot dump -v                        # vorhandene Einträge anzeigen
bcfg boot add 0 fs0:\EFI\Microsoft\Boot\bootmgfw.efi "Windows Boot Manager"
bcfg boot mv 3 0                         # Eintrag 3 an Position 0 verschieben
bcfg boot rm 3                           # Eintrag an Position 3 löschen
reset                                    # Neustart
```

Die Zahl hinter `add`, `mv` und `rm` ist eine **Position** in der Bootreihenfolge (`0` = ganz vorn), keine Nummer wie `Boot0003` bei `efibootmgr`.

Welche Zuordnung `fs0:`, `fs1:` … gilt, hängt vom Gerät ab. Deshalb prüft man mit `ls`, ob die gesuchte Datei dort liegt, bevor man einen Eintrag anlegt.

Aus eigener Notiz (Oktober 2026), die sich auf das Arch-Wiki stützt. **Nicht geprüft:** Der Abruf des Arch-Wikis wurde am 2026-12-16 abgewiesen, und auf echter Hardware ist `bcfg` nicht ausprobiert.

## Verbindungen

- [[Viele Consumer-Boards legen Booteinträge selbst an und können keine eigenen anlegen]] – wann man diesen Weg braucht
- [[Der Fallback-Pfad startet eine Platte auch ohne Booteintrag]] – wie die Shell vom Stick startet
- [[Mit BootNext testet man einen Booteintrag gefahrlos]] – dasselbe aus einem laufenden Linux

## Quellen

- Eigene Notiz, Oktober 2026, nach dem Arch Wiki: [Unified Extensible Firmware Interface](https://wiki.archlinux.org/title/Unified_Extensible_Firmware_Interface), Abschnitt UEFI-Shell und `bcfg`
