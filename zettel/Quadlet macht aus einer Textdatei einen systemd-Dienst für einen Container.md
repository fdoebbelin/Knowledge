---
id: 202611291625
title: Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container
type: zettel
tags:
  - container/podman
  - linux
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Soll ein Podman-Container dauerhaft laufen, beschreibt man ihn mit **Quadlet**. Statt eine Service-Unit von Hand zu schreiben, legt man eine kurze Datei ab, aus der systemd selbst einen Dienst erzeugt. Rootless gehört sie nach `~/.config/containers/systemd/`, hier als `webserver.container`:

```ini
[Unit]
Description=Webserver

[Container]
Image=docker.io/library/nginx:alpine
PublishPort=127.0.0.1:8080:80
Volume=%h/webseite:/usr/share/nginx/html:Z

[Service]
Restart=always

[Install]
WantedBy=default.target
```

Pflicht ist unter `[Container]` nur `Image`. `%h` steht für das Home-Verzeichnis. `[Service]` reicht systemd unverändert weiter.

```bash
systemctl --user daemon-reload          # erzeugt webserver.service
systemctl --user start webserver.service
systemctl --user status webserver.service
journalctl --user -u webserver.service -f
```

## Kein `systemctl enable`

Die erzeugten Dienste lassen sich **nicht** mit `systemctl enable` für den Autostart einschalten. Das erledigt der Abschnitt `[Install]` in der Quadlet-Datei, den der Generator selbst auswertet.

Neben `.container` gibt es weitere Dateiarten, darunter `.pod`, `.network`, `.volume`, `.kube`, `.image` und `.build`. Der ältere Weg `podman generate systemd` ist abgekündigt; empfohlen wird Quadlet.

## Verbindungen

- [[Podman kommt ohne zentralen Daemon aus]] – warum systemd das Überwachen übernimmt
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – nötig, wenn der Dienst ohne Sitzung laufen soll
- [[podman auto-update erneuert dafür gekennzeichnete Container]] – baut auf solchen Diensten auf
- [[Die Volume-Option Z gibt einem Bind-Mount ein eigenes SELinux-Label]] – das `:Z` im Beispiel

## Quellen

- Podman-Handbuch: [podman-systemd.unit](https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html)
- Podman-Handbuch: [podman generate systemd](https://docs.podman.io/en/latest/markdown/podman-generate-systemd.1.html)
