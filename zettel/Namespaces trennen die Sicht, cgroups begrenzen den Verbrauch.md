---
id: 202611291604
title: Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch
type: zettel
tags:
  - container
  - linux
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Einen „Container“ als einzelnes Ding kennt der Linux-Kernel so nicht. Er entsteht aus mehreren Funktionen, die zusammen auf gewöhnliche Prozesse wirken. Die zwei wichtigsten beantworten verschiedene Fragen.

**Namespaces** bestimmen, was ein Prozess **sieht**. Jeder kapselt eine systemweite Ressource, sodass die Prozesse darin eine eigene Instanz bekommen:

| Namespace | eigene Sicht auf |
|---|---|
| PID | Prozessnummern |
| Netzwerk | Schnittstellen, Ports, Routen |
| Mount | eingehängte Dateisysteme |
| User | Benutzer- und Gruppen-IDs |
| UTS | Rechnername |
| IPC | Mittel der Prozesskommunikation |
| cgroup | die Hierarchie der cgroups |
| Time | bestimmte Systemuhren |

**cgroups** bestimmen, wie viel eine Gruppe von Prozessen **verbraucht**. Der Kernel ordnet Prozesse in Gruppen, deren Verbrauch etwa an Prozessorzeit und Speicher sich messen und begrenzen lässt. So kann ein Container die anderen nicht aushungern.

## Weitere Schichten

- **Capabilities** teilen die Rechte von root in einzelne Befugnisse auf, die sich getrennt vergeben oder entziehen lassen.
- **seccomp** filtert, welche Systemaufrufe ein Prozess benutzen darf. Das Standardprofil von Docker erlaubt nur, was auf seiner Liste steht.
- **SELinux** oder **AppArmor** setzen zusätzlich verbindliche Zugriffsregeln durch.

## Verbindungen

- [[Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit]] – warum diese Trennung im Kernel selbst liegen muss
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – was der User-Namespace ermöglicht
- [[Toolbx ist keine Sandbox]] – ein Container, der bewusst wenig trennt

## Quellen

- Linux-Handbuch: [namespaces(7)](https://man7.org/linux/man-pages/man7/namespaces.7.html)
- Linux-Handbuch: [cgroups(7)](https://man7.org/linux/man-pages/man7/cgroups.7.html)
- Docker-Dokumentation: [Docker Engine security](https://docs.docker.com/engine/security/)
- Docker-Dokumentation: [Seccomp security profiles](https://docs.docker.com/engine/security/seccomp/)
