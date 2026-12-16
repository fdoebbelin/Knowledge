---
id: 202612161112
title: Eine neu geschriebene GPT bekommt neue Partitions-GUIDs, und Windows bricht mit 0xc0000225 ab
type: zettel
tags:
  - windows
  - linux/boot
created: 2026-12-16
---

Jede Partition einer GPT hat eine eigene Kennung, die **Partitions-GUID** (unter Linux `PARTUUID`). Stellt man eine gelöschte Tabelle mit den richtigen Grenzen wieder her, stimmen Lage und Größe, die Kennungen aber sind neu. Die alten kennt meist niemand mehr.

Windows merkt sich in seiner Startkonfiguration, der **BCD** auf der EFI-Partition, genau diese Kennungen. Nach der Wiederherstellung startet zwar der Windows Boot Manager, findet sein Windows aber nicht mehr:

```text
Wiederherstellung
Der PC/das Gerät muss repariert werden.
Ein erforderliches Gerät ist nicht verbunden, oder es kann nicht darauf zugegriffen werden.
Fehlercode: 0xc0000225
```

Ein neuer Booteintrag in der Firmware ändert daran nichts, auch nicht per `efibootmgr`: Der Eintrag führt nur bis zum Boot Manager, und der liest weiter die alte BCD. Helfen kann nur, die BCD neu zu schreiben.

## Die alten Kennungen behalten

`sfdisk` übernimmt eine Partitions-GUID, wenn sie im Skript als `uuid=` steht. Das nützt nur, wenn man die alte Kennung noch hat – etwa aus einer früheren Ausgabe von `sfdisk -d` oder aus dem Booteintrag in `efibootmgr -v`, der die EFI-Partition über ihre Kennung nennt. Ob Windows dann ohne Reparatur startet, ist nicht ausprobiert.

Beobachtet im Rettungseinsatz vom 2026-11-16. Dass `sfdisk` ohne `uuid=` neue Kennungen vergibt, ist an einer Abbilddatei nachgestellt (2026-12-16): Alle vier Partitionen hatten danach andere GUIDs, die Dateisysteme ihre alten Kennungen.

## Verbindungen

- [[sfdisk schreibt eine GPT sektorgenau aus einem Textskript]] – der Schritt, der die neuen Kennungen erzeugt
- [[bcdboot baut den Windows-Start aus WinPE neu auf]] – die Abhilfe
- [[Jeder Windows-Startfehler gehört zu einem Glied der Bootkette]] – warum ein Booteintrag hier nicht hilft

## Quellen

- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
- Eigener Test an einer Abbilddatei, 2026-12-16
