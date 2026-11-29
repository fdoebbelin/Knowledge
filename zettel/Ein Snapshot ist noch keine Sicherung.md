---
id: 202611291708
title: Ein Snapshot ist noch keine Sicherung
type: zettel
tags:
  - container/incus
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
---

Ein **Snapshot** hält den Stand einer Instanz fest, damit man dorthin zurückkehren kann. Das ist praktisch vor einem riskanten Eingriff. Eine Sicherung ersetzt er nicht: In Incus liegen Snapshots **im selben Speicherpool** wie die Instanz. Geht dieser verloren, sind sie mit weg.

```bash
incus snapshot create test vor-update
incus snapshot list test
incus snapshot restore test vor-update
incus snapshot delete test vor-update
```

## Was darüber hinaus geht

| Zweck | Befehl |
|---|---|
| zweite Instanz aus einem Snapshot | `incus copy test/vor-update zweite` |
| Instanz als Datei sichern und zurückholen | `incus export test sicherung.tar.gz`, `incus import sicherung.tar.gz` |
| Vorlage für neue Instanzen | `incus publish test/vor-update --alias vorlage` |
| Image als Datei weitergeben | `incus image export vorlage`, `incus image import DATEI` |

Zum Veröffentlichen als Image muss die Instanz gestoppt sein, oder man nimmt einen Snapshot. Zur Sicherung wird eine exportierte Datei erst, wenn sie **woanders** liegt, etwa auf einem anderen Datenträger.
Der Gedanke gilt über Incus hinaus: Was mit dem Original zusammen verloren gehen kann, schützt nicht vor dessen Verlust.

## Verbindungen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – was bei libvirt zu einer Sicherung gehört
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – auch eine Sicherung will geprüft sein

## Quellen

- Incus-Dokumentation: [Backup](https://linuxcontainers.org/incus/docs/main/backup/)
- Incus-Dokumentation: [Instanzen sichern](https://linuxcontainers.org/incus/docs/main/howto/instances_backup/)
- Incus-Dokumentation: [Images erstellen](https://linuxcontainers.org/incus/docs/main/howto/images_create/)
- Incus-Dokumentation: [incus copy](https://linuxcontainers.org/incus/docs/main/reference/manpages/incus/copy/)
