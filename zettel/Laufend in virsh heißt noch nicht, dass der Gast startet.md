---
id: 202611291645
title: Laufend in virsh heißt noch nicht, dass der Gast startet
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft: 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
---

Führt `virsh list` eine VM als **laufend**, dann wird sie ausgeführt. Ob ihr Betriebssystem gestartet ist, sagt das nicht. Auch eine VM, deren Firmware nicht in Gang kommt, kann so erscheinen. Ein schwarzes Fenster hat deshalb viele mögliche Ursachen, die gleich aussehen.

## Schrittweise eingrenzen

| Schritt | zeigt |
|---|---|
| `virsh list --all` | ob die VM überhaupt läuft, und unter welchem Namen |
| `virsh screenshot NAME bild.ppm` | was gerade auf dem virtuellen Bildschirm steht |
| `/var/log/libvirt/qemu/NAME.log` | wie QEMU gestartet wurde und welche Fehler es meldet |
| Protokoll von `swtpm` | ob das emulierte TPM in Ordnung ist |
| `journalctl -b -t dnsmasq-dhcp` | ob der Gast eine Adresse geholt hat (`DHCPACK`), also bis zum Netzwerk gekommen ist |

Die Pfade gelten für die Systemsitzung. Auf einem Fedora-Atomic-System lag das TPM-Protokoll unter `/var/log/swtpm/libvirt/qemu/NAME-swtpm.log`. `NAME` ist der Name aus der Domain-Definition. Wer ihn rät, liest womöglich das alte Protokoll eines früheren Versuchs.

Die DHCP-Zeile gilt für das NAT-Netzwerk von libvirt, in dem `dnsmasq` die Adressen vergibt.

Meldet eine Windows-VM „kein Netzwerk“, kommt es darauf an, **wer** das meldet. Stammt es aus der Starthilfe, ist es meist nur eine Folge: Windows startet nicht, und der Reparaturumgebung fehlt vermutlich der Treiber für die virtio-Karte. Mit einer `e1000e`-Karte hatte die Starthilfe im Versuch Netzwerk, Windows startete trotzdem nicht.

## Ausschalten

- `virsh shutdown NAME` bittet den Gast, herunterzufahren. Er muss darauf reagieren können, dafür braucht es ACPI.
- `virsh destroy NAME` schaltet hart aus, wie das Ziehen des Netzsteckers. Trotz des Namens werden dabei keine Datenträger gelöscht.

## Verbindungen

- [[KVM, QEMU und libvirt teilen sich die Arbeit]] – warum „laufend“ vor allem den Prozess meint
- [[OVMF-Code und OVMF-Variablen müssen zueinander passen]] – eine Ursache für den leeren Bildschirm
- [[libvirt führt System- und Benutzersitzung getrennt]] – wenn die VM gar nicht aufgelistet wird
- [[Windows mit VBS startet unter QEMU 11 nicht, wenn die VM CET sieht]] – ein Startfehler, der sich als Netzwerkfehler ausgab

## Quellen

- libvirt: [virsh](https://libvirt.org/manpages/virsh.html)
- libvirt: [FAQ](https://wiki.libvirt.org/FAQ.html)
