---
id: 202611291704
title: Incus braucht auf Fedora Atomic ein zusätzliches Paket und eine Firewall-Freigabe
type: zettel
tags:
  - container/incus
  - linux/atomic
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
status: entwurf
---

Incus liegt in den Paketquellen von Fedora. Die Incus-Dokumentation nennt dafür `dnf install incus`. Auf einem image-basierten System wie Fedora Sway Atomic ist der entsprechende Weg ein **zusätzliches Paket-Layer** mit anschließendem Neustart.

> **Nicht erprobt.** Die Incus-Dokumentation beschreibt Fedora Atomic nicht. Die Schritte sind übertragen und gehören auf dem eigenen System geprüft.

## Installieren und prüfen

```bash
rpm-ostree install incus
systemctl reboot
```

Nach dem Neustart erst nachsehen, was das Paket mitgebracht hat:

```bash
rpm -q incus
systemctl list-unit-files 'incus*'     # welche Dienste und Sockets gibt es?
getent group incus-admin incus         # welche Gruppen gibt es?
grep root /etc/subuid /etc/subgid      # ID-Bereiche für root
```

Für unprivilegierte Container braucht laut Dokumentation der Benutzer **root** Einträge in `/etc/subuid` und `/etc/subgid`.

## Einrichten

Mit den Namen, die die Prüfung gezeigt hat, üblicherweise:

```bash
sudo systemctl enable --now incus.socket
sudo usermod -aG incus-admin $USER     # danach neu anmelden
incus admin init --minimal             # Grundeinrichtung mit Vorgaben
```

Greift die Gruppe nach dem Anmelden nicht (`id` zeigt sie nicht), lohnt ein Blick, ob sie in `/etc/group` oder nur in `/usr/lib/group` steht. `incus admin init` ohne `--minimal` fragt die Einstellungen einzeln ab.

## Firewall

Fedora benutzt `firewalld`. Für diesen Fall beschreibt die Dokumentation, die Bridge von Incus (üblich `incusbr0`) in die Zone `trusted` zu legen:

```bash
sudo firewall-cmd --zone=trusted --change-interface=incusbr0 --permanent
sudo firewall-cmd --reload
```

Das öffnet den Verkehr von der Bridge zum Host weitgehend. Die Dokumentation weist selbst darauf hin, dass dies ein Sicherheitsrisiko sein kann. Bei Instanzen, denen man nicht traut, gehören engere Regeln her.

## Verbindungen

- [[Wer Incus voll steuern darf, braucht dasselbe Vertrauen wie root]] – bevor man sich in die Gruppe aufnimmt
- [[Docker auf demselben Host kann Incus-Instanzen vom Netz trennen]] – wenn trotz Freigabe kein Netz da ist
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – Überblick über zusätzliche Pakete

## Quellen

- Incus-Dokumentation: [Installing](https://linuxcontainers.org/incus/docs/main/installing/)
- Incus-Dokumentation: [Initialisieren](https://linuxcontainers.org/incus/docs/main/howto/initialize/)
- Incus-Dokumentation: [firewalld](https://linuxcontainers.org/incus/docs/main/howto/network_bridge_firewalld/)
