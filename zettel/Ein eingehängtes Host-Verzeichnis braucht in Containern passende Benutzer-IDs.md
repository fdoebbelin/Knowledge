---
id: 202611291710
title: Ein eingehängtes Host-Verzeichnis braucht in Containern passende Benutzer-IDs
type: zettel
tags:
  - container/incus
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
---

Ein Verzeichnis des Hosts lässt sich als **Plattengerät** in eine Instanz hängen:

```bash
incus config device add test daten disk source=/pfad/auf/dem/host path=/mnt/daten
```

Container sind bei Incus standardmäßig **unprivilegiert**: Sie laufen in einem User-Namespace, ihre Benutzer-IDs werden auf andere IDs des Hosts abgebildet. Die Besitzer der eingehängten Dateien passen dann nicht zu den Benutzern im Container. Zugriffe scheitern oder Dateien erscheinen mit fremdem Besitzer.

Abhilfe schafft die Option `shift=true`. Sie übersetzt die Benutzer- und Gruppen-IDs passend zur Instanz:

```bash
incus config device add test daten disk \
  source=/pfad/auf/dem/host path=/mnt/daten shift=true
```

Laut Incus-FAQ setzt das voraus, dass Kernel und Dateisystem sogenannte **idmapped mounts** unterstützen. Hinweise dazu gibt `incus info`. `shift` gilt nur für Container.

Auf Fedora Atomic gehört in `source` der Pfad unter `/var/home`, denn `/home` ist dort ein Symlink. Entfernt wird die Einbindung mit `incus config device remove test daten`.

Freigegeben wird mit Lese- und, wo die Rechte passen, Schreibzugriff auf echte Dateien. Man hängt deshalb nur ein, was die Instanz braucht.

## Verbindungen

- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – dieselbe Abbildung der IDs bei Podman
- [[Bind-Mounts zeigen ein Host-Verzeichnis, benannte Volumes verwaltet Podman]] – das Gegenstück bei Podman
- [[Auf Fedora Atomic ist das Verzeichnis home ein Symlink]] – warum der Pfad unter `/var/home` zählt

## Quellen

- Incus-Dokumentation: [Plattengerät](https://linuxcontainers.org/incus/docs/main/reference/devices_disk/)
- Incus-Dokumentation: [FAQ](https://linuxcontainers.org/incus/docs/main/faq/)
- Incus-Dokumentation: [Security](https://linuxcontainers.org/incus/docs/main/explanation/security/)
