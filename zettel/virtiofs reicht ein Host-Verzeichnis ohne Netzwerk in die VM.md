---
id: 202611291648
title: virtiofs reicht ein Host-Verzeichnis ohne Netzwerk in die VM
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-11-29
herkunft: 02-Tech/Virtualization/KVM-QEMU/12-dateifreigabe-host-gast.md
status: entwurf
---

**virtiofs** gibt einer virtuellen Maschine Zugriff auf ein Verzeichnis des Hosts. Es läuft nicht über das Netzwerk, anders als eine Freigabe mit Samba. Auf dem Host übernimmt das der Dienst `virtiofsd`.

> Der Ablauf ist aus der Dokumentation zusammengestellt und nicht selbst erprobt.

## In libvirt

Die Domain-Definition braucht **zwei** Ergänzungen: gemeinsam genutzten Speicher und das Dateisystem-Gerät.

```xml
<memoryBacking>
  <source type='memfd'/>
  <access mode='shared'/>
</memoryBacking>

<!-- innerhalb von <devices> -->
<filesystem type='mount' accessmode='passthrough'>
  <driver type='virtiofs'/>
  <source dir='/pfad/auf/dem/host'/>
  <target dir='freigabe'/>
</filesystem>
```

`target dir` ist trotz des Namens **kein Pfad**, sondern ein frei wählbarer **Mount-Tag**, unter dem der Gast die Freigabe findet.

## Im Gast

| Gast | nötig |
|---|---|
| Linux (Kernel ab 5.4) | `sudo mount -t virtiofs freigabe /mnt` |
| Windows | **WinFsp** (mindestens „Core“), dazu virtiofs-Treiber und -Dienst aus virtio-win |

## Grenzen

- Migration wird laut libvirt mit `virtiofsd` vor Version 1.11 nicht unterstützt.
- Snapshots von libvirt sichern den Zustand der freigegebenen Dateien **nicht** mit.
- Ein **gespeicherter VM-Zustand** (`virsh managedsave`) kann sich nicht mehr laden lassen, wenn sich freigegebene Dateien auf dem Host inzwischen geändert haben. Beobachtet mit einem synchronisierten Ordner: `Failed to load state: Inode …: No such file or directory`. Windows startete danach wie nach einem Stromausfall. Mit einer solchen Freigabe die VM besser herunterfahren.
- Was der Gast in der Freigabe löschen oder verändern darf, trifft die echten Dateien auf dem Host. Man gibt deshalb nur frei, was der Gast wirklich braucht.

## Verbindungen

- [[Windows braucht Treiber, um eine virtio-Platte zu sehen]] – virtio-win als Quelle der Treiber
- [[Bind-Mounts zeigen ein Host-Verzeichnis, benannte Volumes verwaltet Podman]] – dieselbe Aufgabe bei Containern
- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – dasselbe Prinzip bei Freigaben

## Quellen

- libvirt: [Sharing files with Virtiofs](https://libvirt.org/kbase/virtiofs.html)
- virtio-win: [Virtiofs: Shared file system](https://virtio-win.github.io/Knowledge-Base/Virtiofs:-Shared-file-system)
- [virtiofs](https://virtio-fs.gitlab.io/)
