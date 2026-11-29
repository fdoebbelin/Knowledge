---
id: 202611291640
title: KVM, QEMU und libvirt teilen sich die Arbeit
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft: 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Wer unter Linux eine virtuelle Maschine startet, hat es mit mehreren Bausteinen zu tun, die oft in einem Atemzug genannt werden:

| Baustein | Aufgabe |
|---|---|
| **KVM** | Hypervisor im Linux-Kernel; nutzt die Virtualisierungsfunktionen des Prozessors (`/dev/kvm`) |
| **QEMU** | bildet die Maschine nach: Prozessor, Speicher, Platten, Netzwerkkarten und weitere Geräte |
| **libvirt** | verwaltet VMs: eine Programmierschnittstelle mit Hintergrunddienst |
| **virsh**, **virt-manager** | Werkzeuge, die libvirt bedienen, auf der Kommandozeile und grafisch |

QEMU kann eine Maschine auch ganz ohne KVM nachbilden. Mit KVM als **Beschleuniger** läuft der Code des Gastes dagegen direkt auf dem Prozessor, was bei gleicher Prozessorarchitektur deutlich schneller ist.

Für die Fehlersuche hilft die Trennung: Eine VM, die libvirt als laufend führt, ist ein QEMU-Prozess. Dessen Einstellungen beschreibt libvirt in einer XML-Datei, der **Domain-Definition**. libvirt nennt eine VM **Domain**.

## Verbindungen

- [[Hypervisoren vom Typ 1 und 2 unterscheiden sich darin, worauf sie laufen]] – wie KVM sich einordnen lässt
- [[libvirt führt System- und Benutzersitzung getrennt]] – die zwei Betriebsarten von libvirt
- [[Laufend in virsh heißt noch nicht, dass der Gast startet]] – was die Statusanzeige wirklich aussagt

## Quellen

- QEMU-Dokumentation: [System Emulation, Introduction](https://www.qemu.org/docs/master/system/introduction.html)
- libvirt: [FAQ](https://wiki.libvirt.org/FAQ.html)
