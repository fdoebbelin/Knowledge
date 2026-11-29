---
id: 202611291703
title: Incus verwaltet Container und virtuelle Maschinen mit einem Werkzeug
type: zettel
tags:
  - container/incus
  - virtualisierung
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
  - 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

**Incus** verwaltet mit denselben Befehlen drei Arten von **Instanzen**: Systemcontainer, Anwendungscontainer aus OCI-Images und virtuelle Maschinen.

```bash
incus launch images:alpine/edge test          # Systemcontainer
incus launch images:debian/12 testvm --vm     # virtuelle Maschine
incus list
incus exec test -- ash                        # Shell darin (bei Alpine ash)
incus stop test
incus delete test                             # --force auch bei laufender Instanz
```

`images:` ist der voreingestellte Image-Server des Projekts Linux Containers. Er bietet Images vieler Distributionen an, ausdrücklich keine offiziellen der jeweiligen Distribution. Welche es gerade gibt, ändert sich.

Für Anwendungscontainer fügt man zuerst eine OCI-Registry als Quelle hinzu:

```bash
incus remote add oci-docker https://docker.io --protocol=oci
incus launch oci-docker:hello-world --ephemeral --console
```

`incus exec` führt Befehle als root aus. Mit `--user` gibt man eine andere **Benutzer-ID** an, einen Namen schlägt Incus nicht nach.

## Herkunft

Incus entstand als von der Community getragene Alternative zu **LXD** von Canonical. Aleksa Sarai hat das Projekt begonnen, gepflegt wird es unter anderem von vielen, die früher an LXD gearbeitet haben. Es steht unter der Apache-2.0-Lizenz.

## Verbindungen

- [[Ein Systemcontainer verhält sich wie ein kleiner Linux-Rechner]] – die Containerart, für die Incus vor allem bekannt ist
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – deshalb kann Incus OCI-Images starten
- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – der andere verbreitete Weg zu VMs unter Linux

## Quellen

- Linux Containers: [Incus](https://linuxcontainers.org/incus/)
- Incus-Dokumentation: [Instanzen anlegen](https://linuxcontainers.org/incus/docs/main/howto/instances_create/)
- Incus-Dokumentation: [Image-Server](https://linuxcontainers.org/incus/docs/main/reference/image_servers/)
