---
id: 202612161115
title: Ein Windows-Stick lässt sich unter Linux ohne install.wim bauen
type: zettel
tags:
  - windows
  - linux
created: 2026-12-16
---

Für eine Reparatur braucht man von der Windows-ISO nur die Startumgebung. Sie steckt in `sources/boot.wim`. Die große Datei `sources/install.wim` enthält das zu installierende Windows. Sie ist größer als 4 GB und passt deshalb nicht auf FAT32, das Dateisystem, das jede UEFI-Firmware lesen kann. Ohne sie lässt sich der Stick unter Linux mit Bordmitteln bauen.

```bash
lsblk -o NAME,SIZE,MODEL,TRAN                        # Stick an TRAN usb und Größe erkennen
sudo wipefs -a /dev/sdX                              # sdX = Stick, alle Daten darauf gehen verloren
echo ',,c,*' | sudo sfdisk --label dos /dev/sdX      # MBR, eine FAT32-Partition, aktiv
sudo mkfs.vfat -F 32 -n WINSTICK /dev/sdX1
udisksctl mount -b /dev/sdX1                         # → /run/media/$USER/WINSTICK
udisksctl loop-setup -r -f ~/Downloads/Win11_*.iso   # ISO einbinden
rsync -rt --info=progress2 --exclude=sources/install.wim \
      /run/media/$USER/<ISO-ORDNER>/ /run/media/$USER/WINSTICK/
ls /run/media/$USER/WINSTICK/efi/boot/bootx64.efi    # Startdatei für UEFI vorhanden?
sync; udisksctl unmount -b /dev/sdX1; udisksctl power-off -b /dev/sdX
```

Die Firmware startet vom Stick die Datei `\efi\boot\bootx64.efi` über den Fallback-Pfad, ganz ohne Booteintrag. Die Aufteilung mit MBR und einer aktiven FAT32-Partition erkannten auch ältere Mainboards zuverlässig.

## Für eine Neuinstallation

Dann muss `install.wim` doch auf den Stick, geteilt in Stücke unter 4 GB. Das Werkzeug dafür kommt aus `wimlib-utils`, auf Fedora Atomic in einer Toolbx:

```bash
wimlib-imagex split <ISO>/sources/install.wim /run/media/$USER/WINSTICK/sources/install.swm 3800
```

Gebaut und benutzt am 2026-11-16 auf Fedora Silverblue 44 mit einer Windows-11-ISO; der Weg über `install.swm` ist nicht ausprobiert.

## Verbindungen

- [[Der Fallback-Pfad startet eine Platte auch ohne Booteintrag]] – warum der Stick ohne Eintrag startet
- [[bcdboot baut den Windows-Start aus WinPE neu auf]] – wofür der Stick gebraucht wird
- [[Ventoy startet viele ISOs von einem Stick, bringt aber vorkompilierte Binärdateien mit]] – ein anderer Weg zum Startmedium

## Quellen

- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
