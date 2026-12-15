---
id: 202611291644
title: OVMF-Code und OVMF-Variablen müssen zueinander passen
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft: 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
---

**OVMF** ist eine UEFI-Firmware für virtuelle Maschinen. Sie besteht aus zwei Dateien: dem **Code** (`<loader>` in der libvirt-XML) und einem **Variablenspeicher** (`<nvram>`), den jede VM für sich bekommt und der aus einer Vorlage entsteht. Es gibt Bauarten mit unterschiedlich großem Flash-Speicher. Code und Variablen müssen aus derselben stammen.

## Welche Pfade gelten

Die Pfade sind je nach Distribution verschieden. Verlässlich sind die **Firmware-Deskriptoren**, JSON-Dateien unter `/usr/share/qemu/firmware/`. Jede nennt eine Code-Datei und die dazu passende Vorlage.

Normalerweise wählt libvirt selbst: Mit `<os firmware='efi'>` sucht es eine passende Firmware und füllt `<loader>` und `<nvram>`.

## Beobachtungen beim Umzug

Beim Übernehmen einer VM von einer anderen Distribution auf Fedora Atomic (Juli 2026):

- Die fremden Pfade in der XML gab es nicht, `virsh define` fand keine Firmware.
- Mit gemischten Bauarten (4M-Variablen zu 2M-Code) lief der QEMU-Prozess, der Bildschirm blieb aber leer. An der Dateigröße war der Unterschied erkennbar: 2M-Code rund 1,9 MB, 4M-Variablen rund 540 kB statt 128 kB.
- Um die **vorhandene** Variablendatei zu behalten, mussten das Attribut `firmware='efi'` **und** der Block `<firmware>…</firmware>` entfernt und `<loader>` und `<nvram>` selbst gesetzt werden. Nur eines zu entfernen, wies libvirt zurück.

Wird Secure Boot umgestellt, muss laut libvirt auch der Variablenspeicher neu aus der Vorlage erzeugt werden. Dabei gehen seine Einträge verloren.

## Verbindungen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – der Variablenspeicher als Teil der Sicherung
- [[Laufend in virsh heißt noch nicht, dass der Gast startet]] – wie sich eine nicht startende Firmware zeigt
- [[Eine UEFI-VM braucht eine eigene, beschreibbare Kopie von OVMF_VARS.fd]] – die Kopie der Vorlage, wenn man QEMU ohne libvirt startet

## Quellen

- libvirt: [Secure Boot](https://libvirt.org/kbase/secureboot.html)
- libvirt: [Domain XML format](https://libvirt.org/formatdomain.html)
- QEMU: [firmware.json](https://gitlab.com/qemu-project/qemu/-/raw/master/docs/interop/firmware.json)
- EDK II: [OvmfPkg README](https://github.com/tianocore/edk2/blob/master/OvmfPkg/README)
