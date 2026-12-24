---
id: 202611291650
title: Virtuelle Maschinen mit KVM
type: struktur
tags:
  - virtualisierung/kvm
created: 2026-11-29
---

Virtuelle Maschinen unter Linux betreiben, vor allem mit Windows als Gast. Erst die Bausteine und die Verbindung zu libvirt, dann Sichern und Umziehen, zuletzt Fehlersuche und Austausch mit dem Gast. Den Unterschied zu Containern behandelt [[Virtualisierung und Container]].

Auf Fedora Sway Atomic waren die Pakete `qemu-kvm`, `edk2-ovmf`, `libvirt-daemon`, `virt-install` und `virt-manager` auf dem geprüften System nicht installiert (November 2026). Wer die Beispiele dort ausführen will, braucht sie zusätzlich. Das ist eine Ausnahme vom Grundsatz, im Alltag nichts zu layern. Ein Beispiel mit QEMU steht bei der Prüfung einer ausgebauten Windows-SSD.

## Bausteine

- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – wer was tut
- [[Eine UEFI-VM braucht eine eigene, beschreibbare Kopie von OVMF_VARS.fd]] – die Firmware, wenn man QEMU direkt startet
- [[libvirt führt System- und Benutzersitzung getrennt]] – warum VMs scheinbar verschwinden
- [[libvirt unterscheidet die laufende von der gespeicherten VM-Definition]] – warum eine Änderung verschwinden oder noch nicht wirken kann

## Windows als Gast

- [[Windows braucht Treiber, um eine virtio-Platte zu sehen]] – installieren und übernehmen
- [[BitLocker in einer VM hängt an ihrem virtuellen TPM]] – was beim Umziehen auf dem Spiel steht
- [[virtiofs reicht ein Host-Verzeichnis ohne Netzwerk in die VM]] – Dateien teilen (Entwurf, nicht erprobt)

## Sichern und umziehen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – die vier Teile
- [[Mit einem Reflink ist eine VM für die Sicherung nur Sekunden aus]] – die Ausfallzeit kurz halten
- [[Ein qcow2-Overlay ist ohne seine unveränderte Basis wertlos]] – woran man eine unvollständige Platte erkennt
- [[Eine VM-Sicherung prüft man mit einer Probe-VM]] – ob sich die Sicherung wirklich wiederherstellen lässt
- [[OVMF-Code und OVMF-Variablen müssen zueinander passen]] – die Firmware auf dem neuen System

## Fehlersuche und Rettung

- [[Laufend in virsh heißt noch nicht, dass der Gast startet]] – schrittweise eingrenzen
- [[Windows mit VBS startet unter QEMU 11 nicht, wenn die VM CET sieht]] – Starthilfe nach einem Update des Hosts
- [[Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an]] – eine Falle auf image-basierten Systemen
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – QEMU als Diagnosewerkzeug
