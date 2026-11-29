---
id: 202611291702
title: Ein Systemcontainer verhält sich wie ein kleiner Linux-Rechner
type: zettel
tags:
  - container
  - container/incus
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
  - 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Container ist nicht gleich Container. Es gibt zwei Arten, sie zu benutzen.

Ein **Systemcontainer** enthält ein vollständiges Linux-Userland und verhält sich wie ein eigener kleiner Rechner: Er bringt ein Init-System mit, in ihm laufen mehrere Prozesse und Dienste, und man arbeitet darin wie auf einem Server. Man richtet ihn ein, pflegt ihn und behält ihn.

Ein **Anwendungscontainer**, wie man ihn mit Docker oder Podman meist benutzt, verpackt eine Anwendung samt ihren Abhängigkeiten. Er läuft, solange ihr Hauptprozess läuft. Statt ihn zu pflegen, ersetzt man ihn durch einen neuen aus einem neuen Image.

| | Systemcontainer | Anwendungscontainer | VM |
|---|---|---|---|
| eigener Kernel | nein | nein | ja |
| verhält sich wie | ein Rechner | ein Programm | ein Rechner |

## Wann was

- **Systemcontainer:** eine Linux-Umgebung zum Ausprobieren oder zum Üben der Systemverwaltung.
- **Anwendungscontainer:** ein einzelner Dienst, etwa eine Datenbank, reproduzierbar gestartet.
- **VM:** wenn es ein anderer Kernel oder ein anderes Betriebssystem sein muss.

## Verbindungen

- [[Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit]] – die Grenze, die für beide Containerarten gilt
- [[Incus verwaltet Container und virtuelle Maschinen mit einem Werkzeug]] – ein Werkzeug für Systemcontainer
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – ein Container für die Entwicklung, eng mit dem Host verbunden

## Quellen

- Incus-Dokumentation: [Containers and VMs](https://linuxcontainers.org/incus/docs/main/explanation/containers_and_vms/)
