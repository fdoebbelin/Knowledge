---
id: 202612161109
title: Ob eine gelöschte SSD noch Daten hat, zeigen ihre ersten Sektoren
type: zettel
tags:
  - linux/boot
  - hardware
created: 2026-12-16
---

Wird auf einer SSD eine Partitionstabelle neu angelegt, kann das Werkzeug der SSD zusätzlich mitteilen, dass die Blöcke frei sind (**TRIM** oder Discard). Danach liefert die SSD für diese Bereiche meist nur noch Nullen, und die Daten sind nicht mehr zu retten. Bevor man Zeit in eine Wiederherstellung steckt, prüft man deshalb, ob überhaupt noch etwas da ist.

## Nicht-Null-Bytes zählen

```bash
sudo dd if=/dev/sdX bs=1M count=512 status=none | tr -d '\0' | wc -c
```

`tr -d '\0'` wirft alle Null-Bytes weg, `wc -c` zählt den Rest. Eine **0** heißt: Die ersten 512 MiB sind leer, die Platte ist vermutlich getrimmt. Eine große Zahl heißt: Hier liegen noch Daten.

## An den üblichen Stellen nachsehen

Windows legt seine Partitionen auf feste Grenzen. Ob dort noch Dateisysteme beginnen, zeigt der erste Sektor:

```bash
sudo dd if=/dev/sdX bs=512 skip=2048   count=1 status=none | strings | head -3   # FAT32: EFI-Partition
sudo dd if=/dev/sdX bs=512 skip=239616 count=1 status=none | strings | head -1   # NTFS bei 100-MB-EFI-Partition
sudo dd if=/dev/sdX bs=512 skip=444416 count=1 status=none | strings | head -1   # NTFS bei 200-MB-EFI-Partition
```

Erscheint `FAT32` bzw. `NTFS`, beginnt dort ein Dateisystem. Die beiden NTFS-Stellen ergeben sich aus der Größe der EFI-Partition und der 16 MiB großen reservierten Partition dahinter.

Alle Befehle lesen nur. Im beschriebenen Einsatz zeigte die SSD über 278 Millionen Nicht-Null-Bytes, `FAT32` bei Sektor 2048 und `NTFS` bei 444416. Nachgestellt am 2026-12-16 an einer Abbilddatei; den Fall einer getrimmten SSD gibt es dort nicht.

## Verbindungen

- [[Eine gültige, aber leere GPT wurde neu angelegt und nicht beschädigt]] – der Befund davor
- [[Partitionsgrenzen lassen sich aus den Bootsektoren von FAT32 und NTFS zurückrechnen]] – wie man aus diesen Sektoren die genaue Lage gewinnt

## Quellen

- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
- Eigener Test an einer Abbilddatei, 2026-12-16
