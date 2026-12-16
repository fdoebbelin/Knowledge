---
id: 202612161110
title: Partitionsgrenzen lassen sich aus den Bootsektoren von FAT32 und NTFS zurückrechnen
type: zettel
tags:
  - linux/boot
  - windows
created: 2026-12-16
---

Fehlen die Einträge in der Partitionstabelle, kennt jedes Dateisystem seine eigene Größe noch. Sie steht in seinem **Bootsektor**, dem ersten Sektor der Partition. Kennt man den Anfang, ergibt sich daraus das Ende.

| Dateisystem | Feld im Bootsektor | Offset | Länge |
|---|---|---|---|
| FAT32 | Gesamtzahl der Sektoren | `0x20` (32) | 4 Byte |
| NTFS | Gesamtzahl der Sektoren | `0x28` (40) | 8 Byte |

```bash
sudo dd if=/dev/sdX bs=512 skip=2048 count=1 status=none | od -An -t u4 -j 32 -N 4   # FAT32 ab 2048
sudo dd if=/dev/sdX bs=512 skip=<START> count=1 status=none | od -An -t u8 -j 40 -N 8  # NTFS
```

**Bei NTFS kommt ein Sektor hinzu.** Der Wert zählt den letzten Sektor der Partition nicht mit, denn dort liegt eine Sicherungskopie des Bootsektors. Partitionsgröße = Wert + 1.

## Windows-Aufteilung

Bei einer UEFI-Installation legt Windows hintereinander an: EFI-Partition (FAT32) ab Sektor 2048, die reservierte Partition (16 MiB, ohne Dateisystem), das Laufwerk `C:` (NTFS) und die Wiederherstellungspartition (NTFS), jeweils an 1-MiB-Grenzen. Aus Anfang und Größe der einen folgt der Anfang der nächsten.

## Gegenprobe vor dem Schreiben

Am letzten Sektor jeder NTFS-Partition muss die Sicherungskopie stehen:

```bash
sudo dd if=/dev/sdX bs=512 skip=<ENDE> count=1 status=none | strings | head -1   # erwartet: NTFS
```

Nur wenn das für jede NTFS-Partition zutrifft, sind die errechneten Grenzen richtig.

Das Skript [[gpt-rekonstruktion.sh]] rechnet alles für die Standard-Aufteilung aus, macht die Gegenprobe und gibt ein Skript für `sfdisk` aus. Es liest nur. Getestet am 2026-12-16 an einer Abbilddatei (1,1 GB, Dateisysteme von `mkfs.vfat` und `mkntfs`): Das Skript gab Lage, Größe, Typ und Disk-ID aller vier Partitionen genau so aus, wie sie vor dem Löschen der Tabelle waren.

## Verbindungen

- [[Ob eine gelöschte SSD noch Daten hat, zeigen ihre ersten Sektoren]] – wo man die Bootsektoren findet
- [[sfdisk schreibt eine GPT sektorgenau aus einem Textskript]] – wie die errechneten Werte auf die Platte kommen

## Quellen

- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
- Eigener Test an einer Abbilddatei, 2026-12-16
