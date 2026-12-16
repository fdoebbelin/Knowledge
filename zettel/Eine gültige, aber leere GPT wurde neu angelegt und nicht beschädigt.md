---
id: 202612161108
title: Eine gültige, aber leere GPT wurde neu angelegt und nicht beschädigt
type: zettel
tags:
  - linux/boot
  - windows
created: 2026-12-16
---

Zeigt eine Platte unter Linux keine Partitionen mehr, gibt es zwei ganz verschiedene Ursachen. Welche vorliegt, entscheidet über den Rettungsweg. Die Prüfung liest nur:

```bash
sudo fdisk -l /dev/sdX
sudo sfdisk --verify /dev/sdX
sudo wipefs /dev/sdX          # ohne -a: listet Signaturen nur auf
```

| Befund | Bedeutung |
|---|---|
| die erste GPT ist beschädigt, die Sicherungskopie am Plattenende ist in Ordnung | Die Tabelle ist kaputt. Werkzeuge wie `gdisk` stellen sie aus der Sicherungskopie wieder her. |
| **keine Fehler**, aber **0 von 128 Partitionen** belegt | Jemand hat eine **neue, leere** Tabelle geschrieben, etwa ein Linux-Installer mit „Neue Partitionstabelle“. Die Sicherungskopie ist dann ebenfalls neu und hilft nicht. |

Im zweiten Fall sind die Partitionen selbst meist noch da. Gelöscht sind nur ihre Einträge. Sie lassen sich wiederherstellen, wenn man ihre genaue Lage kennt oder sie aus den Daten auf der Platte zurückrechnen kann.

Ab diesem Befund gilt: **nichts auf die Platte schreiben**. Nicht partitionieren, nichts installieren, unter Windows nicht „Datenträger initialisieren“ bestätigen. Bei wichtigen Daten vorher ein vollständiges Abbild ziehen.

Nachgestellt am 2026-12-16 an einer Abbilddatei mit Windows-Aufteilung: Nachdem eine neue, leere GPT geschrieben war, meldete `sfdisk --verify` keine Fehler und `0 von 128 Partitionen werden benutzt`. Der Fall einer beschädigten Tabelle ist nicht nachgestellt.

## Verbindungen

- [[Ob eine gelöschte SSD noch Daten hat, zeigen ihre ersten Sektoren]] – der nächste Schritt: Lohnt sich die Wiederherstellung?
- [[ddrescue rettet zuerst das Lesbare und merkt sich den Stand]] – das Abbild vor jedem Schreibversuch
- [[Windows nach gescheiterter Linux-Installation zurückholen]] – der ganze Rettungsweg

## Quellen

- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
- Eigener Test an einer Abbilddatei, 2026-12-16
