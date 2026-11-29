---
id: 202611291626
title: Mit Linger laufen Benutzerdienste auch ohne Anmeldung
type: zettel
tags:
  - linux
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Dienste mit `systemctl --user` verwaltet ein eigener systemd-Prozess je Benutzer. Er ist an dessen Anmeldung gebunden. Für einen Dienst, der wie ein Server arbeiten soll, reicht das nicht.

**Linger** ändert das:

```bash
loginctl enable-linger $USER
```

Für diesen Benutzer startet der Benutzer-Manager dann schon **beim Booten** und läuft **nach dem Abmelden** weiter. Seine eingeschalteten Dienste kommen so ohne Sitzung hoch.

Rückgängig macht es `loginctl disable-linger $USER`. Je nach Systemeinstellung verlangt der Befehl zusätzliche Rechte, dann stellt man `sudo` voran.

Das ist vor allem für rootless Container wichtig, die auf einem Rechner dauerhaft Dienste anbieten.

## Verbindungen

- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – solche Benutzerdienste für Container
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – warum die Dienste einem normalen Benutzer gehören

## Quellen

- systemd-Handbuch: [loginctl](https://www.freedesktop.org/software/systemd/man/latest/loginctl.html)
