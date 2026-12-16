---
id: 202611291734
title: Ein beschädigtes btrfs prüft man zuerst nur lesend
type: zettel
tags:
  - linux/dateisystem
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/03-btrfs und SMART im Live-System prüfen.md
---

Bei Verdacht auf ein defektes btrfs gilt: erst ansehen, nichts verändern. `btrfs check` ändert ohne weitere Optionen nichts am Dateisystem. Es soll dabei **nicht eingehängt** sein. Für die Systempartition startet man deshalb ein Live-System.

```bash
sudo umount -A /dev/sdXN                  # falls das Live-System sie eingehängt hat
sudo btrfs check --readonly /dev/sdXN
```

> **`--repair` nicht auf Verdacht.** Die btrfs-Dokumentation rät davon ab, solange nicht Entwickler oder erfahrene Anwender dazu geraten haben. Zuerst kommt die Datensicherung.

## Im laufenden System

| Befehl | zeigt |
|---|---|
| `sudo btrfs scrub start -B /var` | prüft Prüfsummen aller Daten und Metadaten im eingehängten Dateisystem |
| `sudo btrfs device stats /var` | gezählte Lese-, Schreib-, Flush-, Prüfsummen- und Generationsfehler |

`scrub` liest und prüft Prüfsummen, `check` untersucht den Aufbau des Dateisystems. Das eine ersetzt das andere nicht.

## Ergebnis einordnen

Meldungen wie `parent transid verify failed` deuten auf Metadaten, die nicht zum erwarteten Stand passen, etwa nach einem verlorenen Schreibvorgang. Die Angabe `root <Nummer>` nennt das betroffene Subvolume. `btrfs subvolume list` übersetzt die Nummer in einen Namen. So sieht man, ob System, Benutzerdaten oder `/var` betroffen sind. Ein neues System-Image repariert keinen Fehler im Dateisystem selbst.

Die Ausgabe sollte man in eine Datei schreiben, sie kann sehr lang werden.

Das Arbeitsblatt [[btrfs-Pruefung-Live-System.pdf]] führt in fünf Seiten durch Prüfung, SMART-Test und das Sichern des Ergebnisses aus dem Live-System.

## Verbindungen

- [[SMART-Werte helfen zu entscheiden, ob man eine SSD tauscht]] – ob auch der Datenträger verdächtig ist
- [[Aus einem Live-System rettet man Ergebnisse vor dem Herunterfahren]] – damit die Ausgabe nicht verloren geht
- [[ddrescue rettet zuerst das Lesbare und merkt sich den Stand]] – wenn der Datenträger selbst Lesefehler hat

## Quellen

- btrfs-Dokumentation: [btrfs check](https://btrfs.readthedocs.io/en/latest/btrfs-check.html)
- btrfs-Dokumentation: [btrfs scrub](https://btrfs.readthedocs.io/en/latest/btrfs-scrub.html)
- btrfs-Dokumentation: [btrfs device](https://btrfs.readthedocs.io/en/latest/btrfs-device.html)
