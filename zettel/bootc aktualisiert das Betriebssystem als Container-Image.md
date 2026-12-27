---
id: 202611291614
title: bootc aktualisiert das Betriebssystem als Container-Image
type: zettel
tags:
  - container
  - linux/atomic
created: 2026-11-29
herkunft: 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

**bootc** überträgt das Prinzip der Container-Images auf das ganze Betriebssystem: Das System kommt als OCI-Image aus einer Registry und wird als Ganzes aktualisiert. Zur Laufzeit läuft es aber **nicht in einem Container**. systemd ist wie gewohnt der erste Prozess.

```bash
bootc upgrade                # neues Image holen und vormerken
bootc upgrade --apply        # vorgemerktes Update gleich anwenden, mit Neustart
bootc switch <image>         # ab jetzt einem anderen Image folgen
bootc rollback               # Reihenfolge der Starteinträge zurücktauschen
```

Ein `bootc upgrade` ändert das laufende System nicht. Das neue Image ist für den nächsten Start vorgemerkt.

## Was veränderlich bleibt

Das gilt für das übliche OSTree-Backend. Empfohlen wird die Einstellung mit composefs, bei der das ganze Wurzelverzeichnis einschließlich `/usr` nur lesbar ist.

| Verzeichnis | Verhalten |
|---|---|
| `/etc` | veränderbar; beim Update werden eigene Änderungen mit den neuen Vorgaben zusammengeführt (3-Wege-Merge) |
| `/var` | veränderbar und dauerhaft; Inhalte aus dem Image werden nur beim ersten Image entpackt |

Spätere Änderungen an `/var` im Image kommen also nicht von selbst auf dem System an.

Weil Betriebssystem und Anwendungen dasselbe Format nutzen, lassen sich zum Bauen und Verteilen dieselben Container-Werkzeuge und Registries verwenden.

## Verbindungen

- [[Ein angepinntes Deployment bleibt bei Updates erhalten]] – den Rückweg vor einem `bootc switch` sichern
- [[Ein neuer Benutzer im Image fehlt auf Rechnern mit geänderter passwd]] – eine Folge des Zusammenführens von `/etc`
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – das gemeinsame Format
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – Umgang mit einem image-basierten Fedora
- [[Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc]] – wann `bootc upgrade` nicht mehr geht
- [[Flatpaks kommen nicht ins bootc-Image, sondern werden beim Start nachinstalliert]] – eine Folge davon, dass `/var` nur einmal befüllt wird
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – wo man arbeitet, wenn das Basissystem unangetastet bleiben soll

## Quellen

- bootc: [Dokumentation](https://bootc.dev/bootc/)
- bootc: [Upgrades](https://bootc.dev/bootc/bootc-upgrades.7.html)
- bootc: [Filesystem](https://bootc.dev/bootc/bootc-filesystem.7.html)
