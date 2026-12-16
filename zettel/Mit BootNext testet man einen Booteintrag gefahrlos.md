---
id: 202611291731
title: Mit BootNext testet man einen Booteintrag gefahrlos
type: zettel
tags:
  - linux/boot
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/01-UEFI-Booteinträge anlegen.md
---

`BootNext` gilt **nur für den nächsten Start** und hat dann Vorrang vor `BootOrder`. Die Firmware löscht die Angabe nach der Benutzung. Man startet einen neuen Eintrag deshalb zuerst einmalig. Scheitert er, nimmt der Rechner beim nächsten Mal wieder die gewohnte Reihenfolge. Erst wenn der Test gelingt, ändert man diese dauerhaft.

Vor jeder Änderung den Stand sichern:

```bash
efibootmgr -v > ~/efi-boot-$(date +%F).txt
```

## Anlegen und testen

```bash
sudo efibootmgr -C -d /dev/nvme0n1 -p 1 -L "Mein System" -l '\EFI\fedora\shimx64.efi'
sudo efibootmgr -n 0003          # nur der nächste Start; Nummer aus der Ausgabe
sudo efibootmgr -o 0003,0001     # erst nach gelungenem Test: Reihenfolge setzen
```

| Option | Wirkung |
|---|---|
| `-C` / `-c` | anlegen ohne / mit Aufnahme in `BootOrder` |
| `-d`, `-p` | ganze Platte und Nummer der ESP; ohne Angabe gelten `/dev/sda` und `1` |
| `-L`, `-l` | Name und Pfad der Datei innerhalb der ESP, mit Backslashes |
| `-n` / `-N` | `BootNext` setzen / entfernen |
| `-b 0003 -A` / `-a` | Eintrag deaktivieren / aktivieren |
| `-b 0003 -B` | Eintrag löschen |
| `-D` | Doppelungen aus `BootOrder` entfernen |

`-d` und `-p` sollte man immer angeben. Die Pfade stehen in Anführungszeichen, damit die Backslashes erhalten bleiben. Bei Fedora startet man über `shimx64.efi`, was auch mit Secure Boot funktioniert.

Manche Firmware entfernt Einträge wieder oder setzt die Reihenfolge zurück. Nach dem Neustart lohnt ein Blick mit `efibootmgr -v`.

## Wenn es nicht klappt

| Verhalten | häufige Ursache |
|---|---|
| `EFI variables are not supported on this system` | System läuft im Legacy-Modus oder in einem Container wie einer Toolbx |
| Eintrag nach dem Neustart verschwunden | Die Firmware räumt Einträge für fehlende Platten ab; manche lässt nur eigene Einträge stehen |
| Eintrag da, startet aber nicht | falscher Pfad oder falsche Partition, oder Secure Boot lehnt einen nicht signierten Loader ab |
| Reihenfolge springt zurück | Windows setzt sich nach Updates nach vorn, oder eine Sperre in der Firmware ist aktiv |

Löschen lassen sich Variablen, die nicht zu den bekannten Standardvariablen gehören, erst nach `chattr -i`: Der Kernel legt sie absichtlich schreibgeschützt an, weil manche Firmware ohne sie nicht mehr startet. Die Booteinträge selbst gehören zu den Standardvariablen.

## Verbindungen

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – was hier verändert wird
- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – Voraussetzung für `efibootmgr`
- [[Mit der UEFI-Shell und bcfg legt man Booteinträge ohne Betriebssystem an]] – derselbe Eingriff ohne laufendes Linux

## Quellen

- Debian-Handbuchseite: [efibootmgr(8)](https://manpages.debian.org/trixie/efibootmgr/efibootmgr.8.en.html)
- [efibootmgr](https://github.com/rhboot/efibootmgr)
- Linux-Kernel-Dokumentation: [efivarfs](https://docs.kernel.org/filesystems/efivarfs.html)
- Eigene Notiz, Oktober 2026 (Fehlerbilder, nicht einzeln nachgestellt)
