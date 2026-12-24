---
id: 202612241519
title: libvirt unterscheidet die laufende von der gespeicherten VM-Definition
type: zettel
tags:
  - virtualisierung/kvm
created: 2026-12-24
---

Zu einer laufenden VM führt libvirt **zwei** Definitionen: die, mit der sie gerade läuft, und die gespeicherte, mit der sie das nächste Mal startet. Beide können voneinander abweichen.

| Befehl | zeigt |
|---|---|
| `virsh dumpxml NAME` | bei laufender VM den **laufenden** Stand |
| `virsh dumpxml --inactive NAME` | den Stand für den **nächsten Start** |

## Zwei Folgen

**Eine Korrektur kann verschwinden.** Steht sie nur in der laufenden Definition, scheint alles zu stimmen, bis die VM ausgeschaltet und neu gestartet wird. So kam ein schon behobener Startfehler am selben Tag zurück. Nach einer Änderung deshalb mit `--inactive` nachsehen.

**Eine Korrektur kann noch nicht wirken.** Umgekehrt ändert `virt-xml NAME --edit …` ohne weitere Angabe nur die gespeicherte Definition, auch wenn die VM läuft. Sie gilt erst, nachdem die VM **ganz ausgeschaltet** war. Ein Neustart innerhalb des Gasts reicht nicht. Mit `--update` versucht `virt-xml`, auch die laufende VM zu ändern, was nicht bei jeder Einstellung geht.

Ob beide Stände gleich sind, zeigt der Vergleich:

```bash
diff <(virsh dumpxml NAME) <(virsh dumpxml --inactive NAME)
```

Einige Unterschiede sind normal, etwa Angaben, die erst beim Start vergeben werden.

## Verbindungen

- [[Windows mit VBS startet unter QEMU 11 nicht, wenn die VM CET sieht]] – der Fall, an dem das aufgefallen ist
- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – in die Sicherung gehört der gespeicherte Stand
- [[libvirt führt System- und Benutzersitzung getrennt]] – eine zweite Stelle, an der man leicht die falsche Definition ansieht

## Quellen

- libvirt: [virsh](https://libvirt.org/manpages/virsh.html), Abschnitt `dumpxml`
- Handbuchseite `virt-xml(1)`, Optionen `--define` und `--update`
- Eigene Fehlersuche, 2026-12-24
