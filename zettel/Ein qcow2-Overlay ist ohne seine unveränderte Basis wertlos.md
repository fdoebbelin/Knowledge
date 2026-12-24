---
id: 202612241522
title: Ein qcow2-Overlay ist ohne seine unveränderte Basis wertlos
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-12-24
---

Eine qcow2-Datei kann ein **Overlay** sein: Sie enthält nur die Blöcke, die sich gegenüber einer Basisdatei (backing file) geändert haben. Alles andere liest QEMU aus der Basis. Allein ist ein Overlay deshalb keine Sicherung, auch wenn es viele Gigabyte groß ist.

## Erkennen

```bash
qemu-img info datei.qcow2
```

Erscheint die Zeile `backing file:`, hängt die Datei von der genannten Basis ab. Bei einer laufenden VM braucht der Befehl zusätzlich `-U`.

## Zwei Arten, es zu verlieren

| Basis | Folge |
|---|---|
| fehlt oder liegt woanders | das Overlay lässt sich nicht öffnen |
| wurde inzwischen **verändert** | es öffnet sich, liefert aber eine Mischung aus altem und neuem Stand |

Der zweite Fall ist der tückische: `qemu-img check` meldete im Test keinen Fehler, obwohl sich die Daten geändert hatten. Der Befehl prüft den Aufbau des Overlays, nicht den Inhalt der Basis. Genau das passiert, wenn man eine VM nach dem Anlegen des Overlays mit der Basisdatei weiterlaufen lässt.

## Eigenständig machen

Solange die Basis unverändert ist, fasst `qemu-img convert` beide zu einer unabhängigen Datei zusammen:

```bash
qemu-img convert -O qcow2 overlay.qcow2 eigenstaendig.qcow2
```

## Verbindungen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – eine eigenständige Platte ist einer der vier Teile
- [[Mit einem Reflink ist eine VM für die Sicherung nur Sekunden aus]] – eine Kopie, die sich ebenfalls Blöcke teilt, aber eigenständig bleibt

## Quellen

- QEMU: [qemu-img](https://www.qemu.org/docs/master/tools/qemu-img.html)
- Eigener Test mit QEMU 11.1.3, 2026-12-24
