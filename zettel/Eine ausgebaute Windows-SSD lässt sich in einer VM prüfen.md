---
id: 202611291649
title: Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/KVM-QEMU/13-winpe-rettungs-vm.md
  - 02-Tech/Linux/UEFI-Boot/2026-10-21 Windows-SSD und Legacy-zu-UEFI Umstellung.md
---

Startet ein Windows-Rechner nicht, lässt sich klären, ob es an der SSD oder am PC liegt: Man schließt die ausgebaute SSD per USB-Adapter an einen Linux-Rechner an und reicht das ganze Laufwerk an eine UEFI-VM mit QEMU durch. Startet Windows dort, ist die Startkette auf der SSD weitgehend in Ordnung, und die Ursache liegt eher beim PC. In einem Fall hatte dieser im Legacy-Modus statt mit UEFI gestartet.

> **Vorsicht:** Die VM arbeitet mit dem echten Laufwerk. Schon ein Windows-Start schreibt darauf. Vorher gehören wichtige Daten gesichert. Auf dem Host darf nichts davon eingehängt sein. Bei verschlüsselter SSD den BitLocker-Wiederherstellungsschlüssel bereithalten.

## Auf Fedora Sway Atomic: ausnahmsweise layern

QEMU und die Firmware OVMF waren auf dem geprüften Sway-Atomic-System nicht installiert. Im Alltag soll dort nichts gelayert werden. Für dieses Beispiel ist es eine **bewusste Ausnahme**:

```bash
sudo rpm-ostree install --apply-live qemu-kvm edk2-ovmf
```

`--apply-live` macht neu hinzugefügte Pakete schon im laufenden System nutzbar, ohne Neustart. Dienste werden dabei nicht neu gestartet. Die Pakete sind als Layer vorgemerkt und bleiben so, bis man sie wieder entfernt. Das geht nach getaner Arbeit so, wirksam nach einem Neustart:

```bash
sudo rpm-ostree uninstall qemu-kvm edk2-ovmf
systemctl reboot
```

## Aufbau

Zusätzlich liegt die Windows-ISO bei. Mit `bootindex` hat sie Vorrang. `vars.fd` ist eine frische Kopie der OVMF-Variablenvorlage, damit keine alten Booteinträge mitwirken.

```bash
qemu-system-x86_64 -enable-kvm -machine q35 -cpu host -m 4G -nic none \
  -drive if=pflash,format=raw,readonly=on,file=/usr/share/edk2/ovmf/OVMF_CODE.fd \
  -drive if=pflash,format=raw,file=vars.fd \
  -device ahci,id=ahci \
  -drive file=Windows.iso,format=raw,media=cdrom,readonly=on,if=none,id=cd \
  -device ide-cd,drive=cd,bus=ahci.0,bootindex=0 \
  -drive file=/dev/disk/by-id/LAUFWERK,format=raw,if=none,id=win \
  -device ide-hd,drive=win,bus=ahci.1,bootindex=1
```

Die Firmware-Pfade stammen von Fedora.

- **Richtiges Laufwerk:** Namen wie `/dev/sda` wechseln. Besser den Pfad unter `/dev/disk/by-id/` nehmen und mit `lsblk` gegenprüfen. Ein Startskript lehnt am besten jedes Laufwerk ab, von dem etwas eingehängt ist (`lsblk -no MOUNTPOINTS`), und verlangt vor dem Start eine ausdrückliche Bestätigung.
- **Rechte:** Statt QEMU mit `sudo` zu starten, kann man dem eigenen Benutzer vorübergehend Zugriff geben (`sudo setfacl -m u:$USER:rw GERÄT`, danach `-x u:$USER`). Unter Sway scheiterte QEMU als root an der grafischen Sitzung.
- **CD-Abfrage:** Wer bei „Press any key to boot from CD“ nichts drückt, startet das installierte Windows. Ein Skript kann die Taste über den QEMU-Monitor schicken (`-monitor tcp:127.0.0.1:<port>,server,nowait`, dort `sendkey ret`).
- **Anzeige und Maus:** `-display gtk,zoom-to-fit=on` passt das Bild ans Fenster an; mit `-device qemu-xhci -device usb-tablet` folgt der Mauszeiger, ohne eingefangen zu werden.

Das Skript [[winpe-vm.nu]] fasst das zusammen: Es prüft vor dem Start QEMU, OVMF, ISO, Laufwerk, GPT, Disk-ID und Windows-Aufteilung, nimmt bei jedem Start eine frische Variablendatei und bestätigt die CD-Abfrage selbst. Laufwerk und erwartete Disk-ID sind Pflichtangaben.

## Reparieren

Die normale Windows-ISO startet bereits eine kleine Windows-Umgebung (**WinPE**). Im Setup öffnet Shift+F10 eine Konsole mit Werkzeugen wie `diskpart`, `chkdsk` und `bcdboot`. Fehlen auf der EFI-Partition die Startdateien, schreibt `bcdboot C:\Windows /s S: /f UEFI` sie neu, wenn `S:` zuvor in `diskpart` dieser Partition zugewiesen wurde. `wpeutil shutdown` beendet WinPE. Den ganzen Ablauf beschreibt [[bcdboot baut den Windows-Start aus WinPE neu auf]].

## Verbindungen

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – die häufige Ursache auf der Seite des PCs
- [[OVMF-Code und OVMF-Variablen müssen zueinander passen]] – die Firmware der VM
- [[Eine UEFI-VM braucht eine eigene, beschreibbare Kopie von OVMF_VARS.fd]] – wann man die Kopie behält und wann eine frische besser ist
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – die Falle bei der Prüfung mit `lsblk … | grep -q`
- [[BitLocker in einer VM hängt an ihrem virtuellen TPM]] – warum eine andere Plattform nach dem Schlüssel fragen kann
- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – hier wird QEMU direkt benutzt, ohne libvirt
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – die zusätzlichen Pakete wieder loswerden

## Quellen

- Sitzung vom 19. bis 21.10.2026 (Skript `winpe-vm.nu`, CD-Abfrage, Anzeige)
- QEMU-Dokumentation: [bootindex](https://www.qemu.org/docs/master/system/bootindex.html)
- QEMU-Dokumentation: [Disk Images und Block-Treiber](https://www.qemu.org/docs/master/system/qemu-block-drivers.html)
- Microsoft Learn: [BCDBoot](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/bcdboot)
- rpm-ostree: [Apply live](https://coreos.github.io/rpm-ostree/apply-live/)
- rpm-ostree: [Man-Page (Quelltext)](https://github.com/coreos/rpm-ostree/blob/main/man/rpm-ostree.xml)
