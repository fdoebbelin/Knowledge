---
id: 202612241521
title: Eine VM-Sicherung prüft man mit einer Probe-VM
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-12-24
---

Prüfsummen und `qemu-img check` zeigen, dass die Dateien einer Sicherung unbeschädigt sind. Ob daraus wieder eine startende VM wird, zeigt nur der Versuch. Dafür stellt man sie **neben** dem Original als eigene Probe-VM wieder her.

## Was die Probe-VM eigenes braucht

| Teil | warum |
|---|---|
| Name und UUID | libvirt unterscheidet VMs daran |
| MAC-Adresse | sonst gibt es im Netzwerk zwei gleiche Karten |
| Kopie der Platte | die Sicherung und das Original bleiben unberührt |
| Kopie des NVRAM | sonst schreiben beide VMs in dieselbe Datei |
| Kopie des TPM-Zustands unter der **neuen** UUID | libvirt sucht ihn unter der UUID der VM |

Freigegebene Ordner des Hosts nimmt man heraus, damit die Probe keine echten Dateien verändert. Eine Markierung in `<description>` hilft, beim Aufräumen nur die Probe-VM zu löschen.

## Was der Versuch zeigt

Bei einer Windows-11-VM waren alle Prüfungen fehlerfrei, die Probe-VM landete trotzdem in der Starthilfe. Der gesicherten Definition fehlte eine CPU-Einstellung, die nur in der laufenden VM stand. Ohne die Probe wäre das erst im Ernstfall aufgefallen.

Beim echten Wiederherstellen lohnt deshalb ein Vergleich: Die vorhandene Definition kann neuer und richtiger sein als die gesicherte.

## Verbindungen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – die Teile, die man wiederherstellt
- [[libvirt unterscheidet die laufende von der gespeicherten VM-Definition]] – die Ursache im beschriebenen Fall
- [[BitLocker in einer VM hängt an ihrem virtuellen TPM]] – warum der TPM-Zustand mitkommen muss
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – derselbe Grundsatz bei einzelnen Dateien

## Quellen

- libvirt: [Domain XML format](https://libvirt.org/formatdomain.html)
- Eigene Probe-Wiederherstellung, 2026-12-24
