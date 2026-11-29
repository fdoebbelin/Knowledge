---
id: 202611291603
title: Hypervisoren vom Typ 1 und 2 unterscheiden sich darin, worauf sie laufen
type: zettel
tags:
  - virtualisierung
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Ein **Hypervisor** ist die Software, die virtuelle Maschinen betreibt und ihnen Prozessor, Speicher und Geräte zuteilt. Man unterscheidet zwei Bauarten:

| | läuft auf | typischer Einsatz | Beispiele |
|---|---|---|---|
| **Typ 1** (Bare Metal) | direkt auf der Hardware | Server, Rechenzentrum | VMware vSphere, Microsoft Hyper-V, KVM |
| **Typ 2** (Hosted) | als Programm auf einem Betriebssystem | Arbeitsplatz, Ausprobieren | VirtualBox, VMware Workstation |

Typ 1 kommt ohne den Umweg über ein darunterliegendes System aus. Typ 2 lässt sich wie jede andere Anwendung installieren.

## Der Grenzfall KVM

KVM ist ein Teil des Linux-Kernels. Man benutzt es aus einem ganz normal laufenden Linux heraus, was nach Typ 2 aussieht. Weil KVM aber den Kernel selbst zum Hypervisor macht, ordnet etwa Red Hat es als Typ 1 ein. Die Zweiteilung ist eine Hilfe zur Orientierung und passt nicht auf jedes System gleich gut.

## Verbindungen

- [[Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit]] – was VMs, die ein Hypervisor betreibt, von Containern unterscheidet
- [[gVisor und Kata isolieren Container stärker als Namespaces allein]] – Kata nutzt VMs, um Container zu trennen

## Quellen

- Red Hat: [What is a hypervisor?](https://www.redhat.com/en/topics/virtualization/what-is-a-hypervisor)
- Red Hat: [What is KVM?](https://www.redhat.com/en/topics/virtualization/what-is-KVM)
