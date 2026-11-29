---
id: 202611291647
title: Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an
type: zettel
tags:
  - linux/atomic
created: 2026-11-29
herkunft: 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
---

Auf Systemen, die mit **bootc** als Image ausgeliefert werden, gehört `/var` dem laufenden System. Was das Image dort enthält, wird nur beim **ersten** Image entpackt. Verzeichnisse, die ein später hinzugefügtes Paket unter `/var` mitbringt, erscheinen deshalb nicht von selbst. Das Programm findet seinen Ordner nicht oder darf ihn nicht anlegen.

Die bootc-Dokumentation empfiehlt, solche Verzeichnisse beim Start anlegen zu lassen: mit **systemd-tmpfiles**, oder wo es passt mit `StateDirectory=` in der Service-Unit.

Eine Zeile beschreibt Typ, Pfad, Rechte, Benutzer und Gruppe. `d` steht für ein Verzeichnis:

```text
d /var/lib/beispiel 0750 root root -
```

| Ort der Konfiguration | gedacht für |
|---|---|
| `/usr/lib/tmpfiles.d/` | Pakete und selbst gebaute Images |
| `/etc/tmpfiles.d/` | die Verwaltung des einzelnen Rechners; Vorrang bei gleichem Dateinamen |

`sudo systemd-tmpfiles --create` wendet die Regeln auch ohne Neustart an.

## Ein Beispiel

Auf einem Fedora-Atomic-System fehlte im Juli 2026 `/var/lib/swtpm-localca`. Eine neue VM mit virtuellem TPM startete deshalb nicht („Permission denied“ beim Anlegen des TPM). Ein `tmpfiles.d`-Eintrag mit Besitzer `tss` war die Abhilfe. Ob der Fehler heute noch besteht, ist offen.

## Verbindungen

- [[bootc aktualisiert das Betriebssystem als Container-Image]] – wie sich `/etc` und `/var` bei Updates verhalten
- [[BitLocker in einer VM hängt an ihrem virtuellen TPM]] – wozu die VM ein TPM braucht
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – Umgang mit zusätzlich installierten Paketen

## Quellen

- bootc: [Filesystem](https://bootc.dev/bootc/bootc-filesystem.7.html)
- systemd-Handbuch: [tmpfiles.d](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html)
