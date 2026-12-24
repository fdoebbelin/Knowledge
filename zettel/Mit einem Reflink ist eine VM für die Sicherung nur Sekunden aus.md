---
id: 202612241520
title: Mit einem Reflink ist eine VM für die Sicherung nur Sekunden aus
type: zettel
tags:
  - virtualisierung/kvm
  - linux/dateisystem
created: 2026-12-24
---

Eine VM sichert man am einfachsten ausgeschaltet. Dauert das Komprimieren eines großen Abbilds lange, steht sie aber ebenso lange still. Ein **Reflink** trennt beides: Er friert den Stand sofort ein, die eigentliche Arbeit folgt danach.

Ein Reflink ist eine Kopie, die sich die Datenblöcke mit dem Original teilt. Erst wenn sich auf einer Seite etwas ändert, wird der betroffene Block kopiert. Das braucht ein Dateisystem mit Copy-on-Write wie btrfs, und beide Dateien müssen auf **demselben** Dateisystem liegen.

## Ablauf

1. VM herunterfahren und warten, bis sie wirklich aus ist.
2. Definition, NVRAM und TPM-Zustand kopieren, das Abbild per Reflink einfrieren.
3. VM wieder starten.
4. Den eingefrorenen Stand komprimiert auf das Sicherungsmedium schreiben und prüfen.
5. Den Reflink löschen.

```bash
cp --reflink=always vm.qcow2 vm-eingefroren.qcow2
qemu-img convert -p -O qcow2 -c -o compression_type=zstd vm-eingefroren.qcow2 /ziel/vm.qcow2.part
qemu-img check /ziel/vm.qcow2.part && mv /ziel/vm.qcow2.part /ziel/vm.qcow2
```

- `--reflink=always` bricht ab, wenn kein Reflink möglich ist. Mit `auto` entstünde stillschweigend eine volle Kopie.
- Der vorläufige Name `.part` verhindert, dass eine abgebrochene Sicherung wie eine fertige aussieht.

Der Reflink allein ist **keine** Sicherung: Er liegt auf derselben Platte wie das Original.

Einfrieren, Komprimieren und Prüfen sind mit QEMU 11.1.3 auf btrfs erprobt (2026-12-24, aus 137 GB wurden 56,6 GB). Die VM war dabei schon aus; das Herunterfahren und sofortige Neustarten in einem Zug ist noch nicht getestet.

## Verbindungen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – was außer der Platte dazugehört
- [[Eine VM-Sicherung prüft man mit einer Probe-VM]] – ob die Sicherung taugt
- [[VACUUM INTO sichert eine SQLite-Datenbank im laufenden Betrieb]] – dieselbe Frage nach einem stimmigen Stand, dort ohne Anhalten gelöst

## Quellen

- Handbuchseite `cp(1)`, Option `--reflink`
- QEMU: [qemu-img](https://www.qemu.org/docs/master/tools/qemu-img.html)
- Eigene Sicherung, 2026-12-24
