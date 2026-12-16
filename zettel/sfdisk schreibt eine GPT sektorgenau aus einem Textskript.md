---
id: 202612161111
title: sfdisk schreibt eine GPT sektorgenau aus einem Textskript
type: zettel
tags:
  - linux/boot
created: 2026-12-16
---

`sfdisk` liest eine Partitionstabelle als Text ein und schreibt sie genau so, wie sie dasteht. Das eignet sich, um eine Tabelle mit bekannten Werten wiederherzustellen. Am Inhalt der Partitionen ändert es nichts, es schreibt nur die Tabelle: den Anfang der Platte und die Sicherungskopie am Ende.

```bash
sudo sfdisk --backup --backup-file ~/sdX-gpt-vorher /dev/sdX <<'EOF'
label: gpt
label-id: <bisherige Disk-ID>
unit: sectors
first-lba: 34
last-lba: <Gesamtsektoren − 34>

start=2048,   size=409600,  type=C12A7328-F81F-11D2-BA4B-00A0C93EC93B, name="EFI system partition"
start=411648, size=32768,   type=E3C9E316-0B5C-4DB8-817D-F92DF00215AE, name="Microsoft reserved partition"
start=444416, size=<C:>,    type=EBD0A0A2-B9E5-4433-87C0-68B6B72699C7, name="Basic data partition"
start=<RE>,   size=<RE-Größe>, type=DE94BBA4-06D1-4D40-A16A-BFD50179D6AC, attrs="RequiredPartition,GUID:63"
EOF
```

- `--backup` sichert vorher die Sektoren, die überschrieben werden, in Dateien wie `~/sdX-gpt-vorher-sdX-0x00000200.bak`. Damit ist der alte Stand zurückholbar.
- `label-id` behält die Kennung der Platte. Sie steht auch in der leeren neuen Tabelle und lässt sich mit `sfdisk --disk-id /dev/sdX` auslesen.
- `last-lba` lässt am Ende 33 Sektoren für die Sicherungskopie der Tabelle frei.
- `RequiredPartition,GUID:63` sind die Attribute, die Windows seiner Wiederherstellungspartition gibt: erforderlich, kein Laufwerksbuchstabe.
- Die Typ-GUIDs stehen in derselben Reihenfolge für EFI-Partition, reservierte Partition, Windows-Daten und Wiederherstellung.

`sfdisk -d /dev/sdX` gibt eine vorhandene Tabelle im selben Format aus. Wer das vor einem Eingriff aufhebt, kann die Tabelle später ohne Rechnen zurückschreiben.

## Kontrolle

```bash
sudo sfdisk --verify /dev/sdX
sudo blkid /dev/sdX*
```

`blkid` zeigt wieder die ursprünglichen Kennungen der **Dateisysteme**. Die Kennungen der **Partitionen** sind dagegen neu, wenn das Skript keine `uuid=` angibt.

Getestet am 2026-12-16 an einer Abbilddatei: Fünf Sicherungsdateien entstanden, die Tabelle war danach fehlerfrei, FAT32 und NTFS behielten ihre Kennungen.

## Verbindungen

- [[Partitionsgrenzen lassen sich aus den Bootsektoren von FAT32 und NTFS zurückrechnen]] – woher die Werte kommen
- [[Eine neu geschriebene GPT bekommt neue Partitions-GUIDs, und Windows bricht mit 0xc0000225 ab]] – die Folge der neuen Partitionskennungen
- [[Eine gültige, aber leere GPT wurde neu angelegt und nicht beschädigt]] – der Befund, der diesen Weg erst rechtfertigt

## Quellen

- Handbuchseite `sfdisk(8)`
- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
- Eigener Test an einer Abbilddatei, 2026-12-16
