---
id: 202611291849
title: Für den Ruhezustand reicht zram nicht
type: zettel
tags:
  - linux/systemd
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/Hibernate einrichten.md
---

Zwei Arten zu „schlafen“ werden leicht verwechselt:

- **Bereitschaft** (Suspend): Der Arbeitsspeicher bleibt unter Strom.
- **Ruhezustand** (Hibernate): Ein Abbild des Speichers wird auf einen **dauerhaften Datenträger** geschrieben, und der Rechner kann ganz abschalten.

**zram** ist ein komprimierter Speicherbereich **im Arbeitsspeicher**, oft als Swap benutzt. Beim Abschalten geht sein Inhalt verloren. Für das Abbild des Ruhezustands taugt er deshalb nicht.

## Was gebraucht wird

- Swap auf dem Datenträger, groß genug für das Abbild
- der Kernelparameter `resume=`, der sagt, wo es liegt
- bei einer Swap-**Datei** zusätzlich `resume_offset=`

Eine Swap-Datei auf btrfs muss besondere Bedingungen erfüllen, unter anderem ohne Copy-on-Write und Kompression. Den Versatz ermittelt `btrfs inspect-internal map-swapfile -r <datei>`.

Die Einrichtung unterscheidet sich je nach System. Auf einem image-basierten Fedora gelten andere Werkzeuge für Kernelparameter als auf einem klassischen.

## Kernel-Lockdown

Ist der Lockdown des Kernels aktiv, ist ein **unverschlüsselter** Ruhezustand laut Handbuch nicht erlaubt: Sonst läge das Speicherabbild angreifbar auf dem Datenträger. Der Lockdown kann mit Secure Boot zusammenhängen. Ob er aktiv ist, zeigt `cat /sys/kernel/security/lockdown`. Das klärt man, **bevor** man Swap einrichtet.

## Beides verbinden

`systemctl suspend-then-hibernate` geht zuerst in die Bereitschaft und wechselt später in den Ruhezustand, nach einer Zeitspanne oder bei fast leerem Akku.

## Verbindungen

- [[logind bestimmt, was beim Zuklappen eines Notebooks passiert]] – wo man festlegt, wann das geschieht
- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – warum Anleitungen für klassische Systeme nicht einfach passen

## Quellen

- Linux-Kernel-Dokumentation: [Sleep States](https://docs.kernel.org/admin-guide/pm/sleep-states.html)
- Linux-Kernel-Dokumentation: [swsusp](https://docs.kernel.org/power/swsusp.html)
- Linux-Kernel-Dokumentation: [zram](https://docs.kernel.org/admin-guide/blockdev/zram.html)
- Linux-Handbuch: [kernel_lockdown(7)](https://man7.org/linux/man-pages/man7/kernel_lockdown.7.html)
- btrfs-Dokumentation: [Swapfile](https://btrfs.readthedocs.io/en/latest/Swapfile.html)
- systemd-Handbuch: [sleep.conf](https://www.freedesktop.org/software/systemd/man/latest/systemd-sleep.conf.html)
