---
id: 202611291736
title: Aus einem Live-System rettet man Ergebnisse vor dem Herunterfahren
type: zettel
tags:
  - linux/boot
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/03-btrfs und SMART im Live-System prüfen.md
---

Wer in einem Live-System Prüfprotokolle erzeugt, verliert sie beim Ausschalten, wenn er sie nicht vorher wegschreibt: Das Home-Verzeichnis liegt üblicherweise im Arbeitsspeicher. Ein Stick, der als Abbild eines ISO geschrieben wurde, taugt dafür meist nicht als Ablage.

## Den Live-Stick stecken lassen

Das System liest während des Betriebs vom Stick. Zieht man ihn ab, kann es hängen bleiben, und die ungesicherten Dateien sind verloren.

## Wohin mit den Dateien

| Ziel | worauf achten |
|---|---|
| zweiter USB-Stick an einer anderen Buchse oder einem Hub | nach dem Kopieren auswerfen |
| eine heile Partition, etwa auf einer anderen Platte | nicht auf das geprüfte Dateisystem schreiben; bei Verdacht auf einen defekten Datenträger gar nicht auf diesen |
| das Netz, etwa eine eigene Cloud | Netzverbindung nötig; Protokolle können Seriennummern enthalten |

## Nur eine Buchse frei

Bei Live-Systemen mit `dracut`, wie Fedora, lässt sich das ganze Abbild in den Arbeitsspeicher laden. Dazu hängt man beim Start im Bootmenü (Taste `e`) an die Kernelzeile an:

```text
rd.live.ram=1
```

Danach wird der Stick nicht mehr gebraucht und lässt sich tauschen. Das setzt genug Arbeitsspeicher voraus.

Als Arbeitsblatt für die Prüfung eines btrfs: [[btrfs-Pruefung-Live-System.pdf]].

## Verbindungen

- [[Ein beschädigtes btrfs prüft man zuerst nur lesend]] – die Prüfung, deren Ausgabe man behalten will
- [[Ventoy startet viele ISOs von einem Stick, bringt aber vorkompilierte Binärdateien mit]] – ein anderer Weg zum Live-System

## Quellen

- Handbuch: [dracut.cmdline(7)](https://man7.org/linux/man-pages/man7/dracut.cmdline.7.html)
