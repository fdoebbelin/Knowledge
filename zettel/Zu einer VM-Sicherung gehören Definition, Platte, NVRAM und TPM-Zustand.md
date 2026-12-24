---
id: 202611291642
title: Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
  - 02-Tech/Virtualization/KVM-QEMU/Sicherung einer VM.md
---

Wer nur das Plattenabbild kopiert, hat nicht die ganze VM. Bei einer UEFI-VM mit virtuellem TPM gehören vier Dinge dazu, vorzugsweise bei **ausgeschalteter** VM kopiert:

| Teil | wie man ihn findet |
|---|---|
| Domain-Definition (XML) | `virsh dumpxml --inactive --security-info NAME > vm.xml` |
| Plattenabbilder | `virsh domblklist NAME` |
| NVRAM: die UEFI-Variablen, etwa Booteinträge | Pfad im Element `<nvram>` der XML |
| Zustand des emulierten TPM (`swtpm`) | Verzeichnis zur UUID der VM |

Den TPM-Zustand übersieht man leicht, weil sein Pfad meist nicht in der XML steht. Auf einem Fedora-Atomic-System lag er in der Systemsitzung unter `/var/lib/libvirt/swtpm/<UUID>/` und gehörte `tss:tss`. Steht in der XML ein `<tpm>` mit emuliertem Backend, sollte man den Zustand suchen und nicht annehmen, es gebe keinen.

`--inactive` liefert die gespeicherte Definition, auch wenn die VM gerade läuft. `--security-info` nimmt Angaben mit auf, die sonst fehlen, etwa ein Passwort für die Bildschirmausgabe. Die Datei gehört deshalb nicht in fremde Hände.

## Wiederherstellen

Die Dateien an die Orte legen, die die XML nennt, den TPM-Zustand unter dieselbe UUID, auf SELinux-Systemen die Labels mit `restorecon` richtigstellen, dann `virsh define vm.xml`. Der Name der VM kommt aus dem Element `<name>`, nicht aus dem Dateinamen. Er kann Leerzeichen enthalten.

## Vorsicht beim Löschen

`virsh undefine` hat Optionen, die NVRAM und TPM-Zustand mitlöschen oder behalten (`--nvram` und `--keep-nvram`, `--tpm` und `--keep-tpm`). Vor dem Entfernen einer VM sollte feststehen, welche gemeint ist.

## Verbindungen

- [[BitLocker in einer VM hängt an ihrem virtuellen TPM]] – warum der TPM-Zustand so wichtig sein kann
- [[OVMF-Code und OVMF-Variablen müssen zueinander passen]] – die häufige Hürde beim Umzug auf ein anderes System
- [[libvirt unterscheidet die laufende von der gespeicherten VM-Definition]] – warum `--inactive` nötig ist
- [[Mit einem Reflink ist eine VM für die Sicherung nur Sekunden aus]] – die VM nur kurz anhalten
- [[Eine VM-Sicherung prüft man mit einer Probe-VM]] – die Wiederherstellung ausprobieren
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – auch eine Sicherung zählt erst, wenn sie sich wiederherstellen lässt

## Quellen

- libvirt: [Domain XML format](https://libvirt.org/formatdomain.html)
- libvirt: [virsh](https://libvirt.org/manpages/virsh.html)
- libvirt: [FAQ](https://wiki.libvirt.org/FAQ.html)
