---
id: 202611291602
title: Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit
type: zettel
tags:
  - container
  - virtualisierung
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Eine **virtuelle Maschine** bildet einen ganzen Rechner nach. In ihr startet ein vollständiges Betriebssystem mit eigenem Kernel. Ein **Container** ist dagegen ein abgeschotteter Prozess auf dem Host: Er bringt die Anwendung und ihre Dateien mit, benutzt aber den Kernel, der schon läuft.

| | VM | Container |
|---|---|---|
| Kernel | eigener | der des Hosts |
| mitgebracht | ganzes Betriebssystem | Anwendung und Abhängigkeiten |
| Aufwand | größer | kleiner |
| Trennung | an der virtuellen Maschine | durch Funktionen des gemeinsamen Kernels |

Daraus folgt fast alles Weitere. Container sind kleiner und starten schneller, weil kein zweites System hochfahren muss. Ein Linux-Container braucht aber einen Linux-Kernel. Auf Windows und macOS läuft dafür im Hintergrund eine Linux-VM.

Auch die Sicherheit hängt daran: Eine Lücke im gemeinsamen Kernel betrifft die Grenze aller Container auf diesem Host. Wer fremde Systeme oder nicht vertrauenswürdigen Code trennen will, hat mit einer VM die stärkere Grenze.

Beides schließt sich nicht aus. Container laufen oft innerhalb von VMs.

## Verbindungen

- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – womit der Kernel Container voneinander trennt
- [[gVisor und Kata isolieren Container stärker als Namespaces allein]] – Zwischenwege, wenn der geteilte Kernel zu wenig ist
- [[Hypervisoren vom Typ 1 und 2 unterscheiden sich darin, worauf sie laufen]] – die Schicht, auf der VMs laufen

## Quellen

- Docker-Dokumentation: [What is a container?](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-container/)
