---
id: 202611291621
title: Bind-Mounts zeigen ein Host-Verzeichnis, benannte Volumes verwaltet Podman
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Daten, die einen Container überdauern sollen, legt man außerhalb seiner Schreibschicht ab. Beide üblichen Wege benutzen die Option `-v`. Entscheidend ist, was vor dem Doppelpunkt steht:

| | Angabe | wo die Daten liegen |
|---|---|---|
| **Bind-Mount** | ein Pfad, z. B. `./webseite:/inhalt` | in genau diesem Verzeichnis des Hosts |
| **benanntes Volume** | ein Name, z. B. `daten:/inhalt` | in einem von Podman verwalteten Speicher |

```bash
podman run --rm -v ./webseite:/inhalt docker.io/library/alpine ls /inhalt
podman run --rm -v daten:/inhalt docker.io/library/alpine touch /inhalt/datei
podman volume ls
podman volume inspect daten
```

Gibt es das benannte Volume noch nicht, legt Podman es an. Es bleibt bestehen, wenn der Container entfernt wird, auch bei `podman rm --volumes`. Das räumt nur **anonyme** Volumes ab. `podman volume rm daten` löscht Volume und Daten.

## Wann was

- **Bind-Mount**, wenn man die Dateien vom Host aus sehen und bearbeiten will, etwa Quelltext oder eine Webseite.
- **Benanntes Volume**, wenn nur Container die Daten brauchen, etwa die Dateien einer Datenbank.

Auf Systemen mit SELinux braucht ein Bind-Mount oft zusätzlich ein passendes Label.

## Verbindungen

- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – warum Daten überhaupt ausgelagert werden
- [[Die Volume-Option Z gibt einem Bind-Mount ein eigenes SELinux-Label]] – der Zusatz für SELinux
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – eine fest eingerichtete Freigabe zwischen Host und Container

## Quellen

- Podman-Handbuch: [podman run](https://docs.podman.io/en/latest/markdown/podman-run.1.html)
- Podman-Handbuch: [podman volume](https://docs.podman.io/en/latest/markdown/podman-volume.1.html)
