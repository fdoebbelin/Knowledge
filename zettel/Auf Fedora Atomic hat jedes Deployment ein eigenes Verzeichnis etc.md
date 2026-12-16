---
id: 202612161131
title: Auf Fedora Atomic hat jedes Deployment ein eigenes Verzeichnis etc
type: zettel
tags:
  - linux/atomic
created: 2026-12-16
---

Ein image-basiertes Fedora hält meist zwei Systemstände bereit, sogenannte **Deployments**: den aktuellen und einen zum Zurückrollen. Jedes liegt in einem eigenen Verzeichnis und hat dort ein **eigenes `/etc`** mit eigener Passwortdatei, eigenen Diensteinstellungen und eigener `fstab`:

```text
/ostree/deploy/fedora/deploy/<hash>.0/etc/shadow
/ostree/deploy/fedora/deploy/<anderer hash>.0/etc/shadow
```

Im laufenden System sieht man nur das `/etc` des gestarteten Deployments. Beim nächsten Update übernimmt das neue Deployment die eigenen Änderungen daraus.

## Wann das wichtig wird

Wer von außen etwas unter `/etc` ändert – etwa aus einem Live-System ein Passwort –, muss das Deployment treffen, das startet. Welches das ist, steht im Booteintrag:

```bash
grep -H -E '^title|ostree=' /boot/loader/entries/*.conf
ls -l /ostree/boot.0/fedora/*/0
```

Der Eintrag mit `(ostree:0)` im Titel ist der Standard. Sein `ostree=`-Pfad endet in einem Symlink `…/0`, der auf das Deployment zeigt. Startet man später die ältere Version, gilt dort noch der alte Stand, etwa das alte Passwort.

Nachgesehen am 2026-12-16 auf Fedora Sway Atomic 44: zwei Deployments, jedes mit eigenem `etc/shadow`; die Symlinks unter `/ostree/boot.0/fedora/` zeigten auf je eines davon.

## Verbindungen

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – woher die zwei Systemstände kommen
- [[Ein vergessenes Fedora-Passwort setzt man aus einem Live-System zurück]] – wo diese Unterscheidung entscheidet
- [[Auf Fedora Atomic ist das Verzeichnis home ein Symlink]] – eine weitere Eigenheit der Verzeichnisse auf Atomic

## Quellen

- Eigene Beobachtung an Fedora Sway Atomic 44, 2026-12-16
