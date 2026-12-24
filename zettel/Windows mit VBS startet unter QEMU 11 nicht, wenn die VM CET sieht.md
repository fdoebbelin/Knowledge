---
id: 202612241518
title: Windows mit VBS startet unter QEMU 11 nicht, wenn die VM CET sieht
type: zettel
tags:
  - virtualisierung/kvm
  - windows
created: 2026-12-24
---

Nach dem Update eines Linux-Hosts von QEMU 10 auf **QEMU 11** kann eine Windows-11-VM nur noch in der Starthilfe landen. Windows, Platte und Netzwerk sind dabei in Ordnung. Betroffen sind VMs mit `host-passthrough`, in denen **VBS** läuft, die Schutzfunktion von Windows, die auf dem eigenen Hypervisor (Hyper-V) aufbaut.

## Woran man es erkennt

- Windows bricht nach wenigen Sekunden ab, nach mehreren Versuchen erscheint die Starthilfe, zum Teil mit `0xc0000001`.
- `SrtTrail.txt`, das Protokoll der Starthilfe, nennt keine Ursache.
- Das Ereignisprotokoll von Windows enthält zu den Versuchen nichts, weil der Abbruch davor liegt.

## Abhilfe

QEMU 11 zeigt der VM die CPU-Schutzfunktion **CET**. Blendet man ihre beiden Teile aus, startet Windows wieder. Laut Fehlerbericht genügt es nicht, nur einen davon abzuschalten.

```xml
<cpu mode='host-passthrough' check='none' migratable='on'>
  <feature policy='disable' name='cet-ss'/>
  <feature policy='disable' name='cet-ibt'/>
</cpu>
```

Eintragen lässt sich das bei ausgeschalteter VM mit:

```bash
virt-xml -c qemu:///system NAME --edit --cpu host-passthrough,disable=cet-ss,disable=cet-ibt
```

## Was offen ist

Der Fehlerbericht bei QEMU war im Dezember 2026 noch offen. Im Fedora-Forum gilt CET nur als Nebenschauplatz: Unvollständig sei die Unterstützung von **MBEC** in KVM. Dort startete eine VM auch, wenn statt CET nur `vmx-mbec` abgeschaltet war. Das ist hier nicht getestet. In beiden Fällen ist es ein Umweg, den man nach einem korrigierten QEMU wieder ausbaut.

Selbst beobachtet mit QEMU 11.1.3 und libvirt 12.6.0 auf einem Intel Core der 12. Generation (Fedora 45, 2026-12-24).

## Verbindungen

- [[libvirt unterscheidet die laufende von der gespeicherten VM-Definition]] – warum der Fehler nach einer Korrektur wiederkommen kann
- [[Laufend in virsh heißt noch nicht, dass der Gast startet]] – so grenzt man ein, wie weit der Gast kommt
- [[Jeder Windows-Startfehler gehört zu einem Glied der Bootkette]] – hier ist die Bootkette heil, die Ursache liegt in der virtuellen CPU

## Quellen

- QEMU: [Fehlerbericht 4801](https://gitlab.com/qemu-project/qemu/-/work_items/4801)
- Fedora Discussion: [Fedora 45 vmm upgrade issues](https://discussion.fedoraproject.org/t/fedora-45-vmm-upgrade-issues/208197)
- Proxmox-Forum: [Boot-Schleife mit QEMU 11 und Hyper-V](https://forum.proxmox.com/threads/183349/)
- Eigene Fehlersuche, 2026-12-24
