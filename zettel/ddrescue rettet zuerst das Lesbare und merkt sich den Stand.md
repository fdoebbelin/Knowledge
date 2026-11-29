---
id: 202611291737
title: ddrescue rettet zuerst das Lesbare und merkt sich den Stand
type: zettel
tags:
  - linux/dateisystem
created: 2026-11-29
herkunft: 02-Tech/Linux/ddrescue.md
---

**GNU ddrescue** liest beschädigte Datenträger in ein Abbild aus. Ein Lesefehler beendet den Lauf nicht. Man holt zuerst, was sich problemlos lesen lässt, und kümmert sich danach um die schwierigen Stellen.

Den Fortschritt hält eine **Mapfile** fest. Sie sollte immer dabei sein: Ohne sie lässt sich eine Rettung laut Handbuch nicht fortsetzen, sondern nur neu beginnen.

## Beispiel: eine CD

```bash
ddrescue -b 2048 -d -n -v /dev/sr0 disc.iso disc.map    # erster, schneller Durchgang
ddrescue -b 2048 -d -r 3 -v /dev/sr0 disc.iso disc.map  # Lücken mit Wiederholungen angehen
ddrescuelog -t disc.map                                 # Stand ansehen
```

| Option | Wirkung |
|---|---|
| `-b 2048` | Sektorgröße der Quelle, hier die einer Daten-CD (Vorgabe 512) |
| `-d` | direkter Zugriff auf die Quelle, am Cache des Systems vorbei |
| `-n` | die Scraping-Phase auslassen |
| `-N` | die Trimming-Phase auslassen |
| `-r 3` | drei Wiederholungsdurchgänge (Vorgabe 0) |
| `-i`, `-s` | Startposition und höchstens zu kopierende Menge; so lassen sich Bereiche einzeln lesen |
| `-T` | Grenze für die Zeit seit dem letzten erfolgreichen Lesen |

Bei `-T` ist Vorsicht angebracht: Ein großer defekter Bereich kann die Grenze erreichen, obwohl dahinter noch Lesbares liegt.

Das Abbild und die Mapfile gehören **auf einen anderen, heilen Datenträger**, niemals auf den, der gerettet wird. Quelle und Ziel prüft man vor dem Start zweimal. Je Laufwerk läuft nur ein ddrescue zur selben Zeit.

Zum Retten einer Systemplatte arbeitet man aus einem Live-System. In manchen Distributionen heißt das Paket `gddrescue`.

## Verbindungen

- [[SMART-Werte helfen zu entscheiden, ob man eine SSD tauscht]] – Anzeichen, dass es Zeit für eine Rettung ist
- [[Ein beschädigtes btrfs prüft man zuerst nur lesend]] – Fehler im Dateisystem statt auf dem Datenträger

## Quellen

- Debian-Handbuchseite: [ddrescue(1)](https://manpages.debian.org/trixie/gddrescue/ddrescue.1.en.html)
- Debian-Handbuchseite: [ddrescuelog(1)](https://manpages.debian.org/trixie/gddrescue/ddrescuelog.1.en.html)
