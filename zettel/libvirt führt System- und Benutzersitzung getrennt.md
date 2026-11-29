---
id: 202611291641
title: libvirt führt System- und Benutzersitzung getrennt
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
  - 02-Tech/Virtualization/KVM-QEMU/Virt-Install Hinweis Erklärung.md
---

libvirt kennt zwei Verbindungen, die voneinander unabhängige VMs führen:

| | `qemu:///system` | `qemu:///session` |
|---|---|---|
| Dienst läuft | systemweit mit root-Rechten | unter der eigenen Benutzerkennung |
| Netzwerk | alle üblichen Möglichkeiten | eingeschränkt, etwa keine TAP-Geräte |

Der Zugriff auf die Systemverbindung braucht eine Berechtigung, oft über die Gruppe `libvirt`.

## Die typische Verwirrung

Eine VM, die in der einen Sitzung angelegt wurde, **gibt es in der anderen nicht**. Zeigt ein Werkzeug keine VMs oder meldet es keinen Hypervisor, obwohl welche laufen, schaut es oft in die falsche Sitzung. Welche es ohne Angabe wählt, hängt vom Werkzeug und von der Einrichtung ab. `virsh` nimmt für normale Benutzer laut libvirt-FAQ die Benutzersitzung. Verlässlich ist die ausdrückliche Angabe:

```bash
virsh --connect qemu:///system list --all
virt-manager --connect qemu:///system
virsh uri                                   # zeigt die aktuelle Verbindung
```

Als Voreinstellung dient die Umgebungsvariable `LIBVIRT_DEFAULT_URI`.

## Welche wählen?

Für VMs, die vollwertiges Netzwerk brauchen oder dauerhaft wie ein eigener Rechner laufen, liegt die Systemsitzung nahe. Für einfache VMs, die ohne root auskommen sollen, reicht oft die Benutzersitzung.

## Verbindungen

- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – wo libvirt in diesem Gefüge steht
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – dieselbe Abwägung zwischen Rechten und Möglichkeiten bei Containern

## Quellen

- libvirt: [Connection URIs](https://libvirt.org/uri.html)
- libvirt: [QEMU/KVM-Treiber](https://libvirt.org/drvqemu.html)
- libvirt: [Domain XML format](https://libvirt.org/formatdomain.html)
- libvirt: [FAQ](https://wiki.libvirt.org/FAQ.html)
