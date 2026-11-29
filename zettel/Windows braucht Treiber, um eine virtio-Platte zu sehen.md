---
id: 202611291646
title: Windows braucht Treiber, um eine virtio-Platte zu sehen
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft: 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
---

**virtio** sind Geräte, die eigens für virtuelle Maschinen entworfen sind. Sie ahmen keine echte Hardware nach. Dafür braucht der Gast passende Treiber. Linux bringt sie üblicherweise mit, Windows nicht. Sie kommen vom Datenträger **virtio-win**.

## Neuinstallation

Das Windows-Setup zeigt eine virtio-Platte zunächst gar nicht an. Deshalb legt man `virtio-win.iso` als **zweites** CD-Laufwerk bei und wählt im Setup „Treiber laden“. Das Paket `virtio-win-guest-tools` installiert später im laufenden Windows die übrigen Treiber.

## Vorhandene Installation übernehmen

Wurde Windows ohne diese Treiber installiert, sollte die Platte zunächst an einem **SATA**-Bus hängen, den Windows von sich aus bedienen kann. Erst wenn der virtio-Treiber installiert ist, stellt man um. Sonst findet Windows sein Startlaufwerk nicht, was sich als `INACCESSIBLE_BOOT_DEVICE` zeigen kann.

SATA ist der sichere Weg zum ersten Start, virtio der schnellere für den Betrieb.

## Verbindungen

- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – QEMU stellt die virtuellen Geräte bereit
- [[virtiofs reicht ein Host-Verzeichnis ohne Netzwerk in die VM]] – ein weiteres virtio-Gerät, das unter Windows Treiber braucht

## Quellen

- virtio-win: [Driver installation](https://virtio-win.github.io/Knowledge-Base/Driver-installation)
