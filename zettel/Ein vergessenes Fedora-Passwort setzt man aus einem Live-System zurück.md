---
id: 202612161129
title: Ein vergessenes Fedora-Passwort setzt man aus einem Live-System zurück
type: zettel
tags:
  - linux
  - linux/atomic
created: 2026-12-16
herkunft: 02-Tech/Linux/Fedora/Passwort-Reset über Live-System.md
status: entwurf
---

Hat man das Passwort des einzigen Benutzers vergessen, startet man von einem Fedora-Live-Stick und ändert das Passwort in der Passwortdatei des installierten Systems. Gebraucht wird nur Zugriff auf die Platte, kein altes Passwort.

> **Entwurf, nicht durchgespielt.** Die Pfade sind an einem laufenden Fedora Sway Atomic 44 gelesen, der Reset selbst ist nicht ausprobiert. Ob die neue Passwortdatei danach das passende SELinux-Label trägt, ist nicht geprüft.

## Ablauf auf Fedora Atomic

1. Vom Fedora-Live-Stick starten und ein Terminal öffnen.
2. Die Root-Partition finden: btrfs, auf den Schulungs-PCs mit dem Label `fedora_fedora`.
   ```bash
   lsblk -o NAME,SIZE,FSTYPE,LABEL
   ```
3. Das Subvolume `root` einhängen. Es enthält auf Atomic nicht das laufende System, sondern dessen Ablage unter `ostree/`:
   ```bash
   sudo mount -o subvol=root /dev/sdXN /mnt
   ```
4. Das Deployment finden, das startet. Der Booteintrag mit `(ostree:0)` im Titel ist der Standard; sein Pfad `ostree=/ostree/boot.0/…/0` ist ein Symlink auf das Deployment. Die Booteinträge liegen auf der kleinen ext4-Partition für `/boot`:
   ```bash
   sudo mount /dev/sdXM /mnt/boot        # sdXM = /boot-Partition
   grep -H -E '^title|ostree=' /mnt/boot/loader/entries/*.conf
   readlink /mnt/ostree/boot.0/fedora/<prüfsumme>/0
   ```
5. Das Passwort im Verzeichnis dieses Deployments setzen. `passwd` aus den shadow-utils kann das mit `-R` direkt, ohne vorher mit `chroot` hineinzuwechseln:
   ```bash
   sudo passwd -R /mnt/ostree/deploy/fedora/deploy/<hash>.0 <benutzer>
   ```
6. Aushängen und neu starten: `sudo umount /mnt/boot /mnt`, dann `systemctl reboot`.

Auf einem herkömmlichen Fedora entfällt Schritt 4: Das eingehängte Subvolume `root` ist dort selbst das System, und `-R` zeigt auf `/mnt`. Ist die Platte mit LUKS verschlüsselt, muss sie vor Schritt 3 mit ihrer Passphrase geöffnet werden.

## Verbindungen

- [[Auf Fedora Atomic hat jedes Deployment ein eigenes Verzeichnis etc]] – warum es auf das richtige Deployment ankommt
- [[Wer an die Platte kommt, umgeht das Anmeldepasswort]] – die Kehrseite dieses Wegs
- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – den Live-Stick im passenden Modus starten
- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – woher die Deployments kommen

## Quellen

- Handbuchseite `passwd(1)` aus shadow-utils 4.19, Option `-R`
- Eigene Notiz zu einem anderen System (CachyOS), Inhalt für Fedora neu erarbeitet
- Eigene Beobachtung an Fedora Sway Atomic 44, 2026-12-16 (Pfade, nur lesend)
