---
id: 202612151106
title: Eine UEFI-VM braucht eine eigene, beschreibbare Kopie von OVMF_VARS.fd
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-12-15
---

Startet man eine VM mit UEFI direkt mit QEMU, ohne libvirt, kümmert man sich selbst um die Firmware OVMF. Sie besteht aus zwei Dateien, die unterschiedlich behandelt werden:

| Datei | Inhalt | Zugriff |
|---|---|---|
| `OVMF_CODE.fd` | der Programmcode der Firmware | nur lesen, für alle VMs dieselbe |
| `OVMF_VARS.fd` | der Variablenspeicher (NVRAM): Booteinträge, Einstellungen, Secure-Boot-Schlüssel | beschreibbar, eine Kopie je VM |

Die mitgelieferte `OVMF_VARS.fd` ist nur eine **Vorlage**. Gibt man sie direkt an, scheitert die VM am Schreibschutz, oder sie verändert die Vorlage für alle späteren VMs. Auf Fedora Atomic ist `/usr` ohnehin schreibgeschützt.

## Einmal kopieren, dann behalten

Installiert ein Betriebssystem seinen Bootloader, trägt es ihn in den Variablenspeicher ein. Damit der Eintrag den nächsten Start übersteht, braucht die VM eine eigene Kopie, die bleibt:

```bash
vars="$HOME/.local/share/<vm>/vars.fd"
mkdir -p "$(dirname "$vars")"
[[ -f "$vars" ]] || cp /usr/share/edk2/ovmf/OVMF_VARS.fd "$vars"

qemu-system-x86_64 -enable-kvm -machine q35 -m 4G \
  -drive if=pflash,format=raw,readonly=on,file=/usr/share/edk2/ovmf/OVMF_CODE.fd \
  -drive if=pflash,format=raw,file="$vars" \
  …
```

Die Abfrage `[[ -f … ]]` ist der wichtige Teil: Wer bei jedem Start neu kopiert, verliert jedes Mal die Booteinträge. Umgekehrt ist eine frische Kopie genau richtig, wenn alte Einträge ausdrücklich nicht mitwirken sollen.

Getestet auf Fedora Sway Atomic 44 mit den gelayerten Paketen `qemu-kvm` und `edk2-ovmf` (siehe die Ausnahme im Strukturzettel). TPM und Secure Boot für Windows 11 sind nicht geprüft.

## Verbindungen

- [[OVMF-Code und OVMF-Variablen müssen zueinander passen]] – die beiden Dateien müssen außerdem aus derselben Bauart stammen
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – dort wird die Kopie absichtlich frisch angelegt
- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – die eigene Kopie gehört zur Sicherung
- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – mit libvirt legt dieses die Kopie selbst an

## Quellen

- EDK II: [OvmfPkg README](https://github.com/tianocore/edk2/blob/master/OvmfPkg/README)
- Eigener Test, 2026-12-15
