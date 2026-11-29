---
id: 202611291628
title: Compose-Dateien laufen auch mit Podman
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Eine Compose-Datei beschreibt mehrere zusammengehörige Container. Man muss dafür nicht bei Docker bleiben. Es gibt zwei Zugänge.

## `podman compose`

```bash
podman compose up -d
```

Der Befehl ist nur eine **dünne Hülle**: Die eigentliche Arbeit macht ein externes Programm, etwa `docker-compose` oder `podman-compose`. Eines davon muss installiert sein. Sind beide da, hat `docker-compose` Vorrang. Wie gut eine Datei funktioniert, hängt also davon ab, welches Programm dahintersteht.

## Docker-Werkzeuge gegen den Podman-Socket

Podman kann eine zur Docker-API passende Schnittstelle anbieten. Werkzeuge, die Docker erwarten, werden über `DOCKER_HOST` dorthin geschickt (Bash-Schreibweise):

```bash
systemctl --user start podman.socket
export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock
docker-compose up -d
```

In Compose-Dateien gehören vollständige Image-Namen, dann ist nicht offen, aus welcher Registry sie kommen. Für einen einzelnen Rechner ist Quadlet eine Alternative ohne Compose.

## Verbindungen

- [[docker compose up --build baut die Images mit Cache neu]] – Verhalten von Compose beim Bauen
- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – der Weg über systemd
- [[Ein vollständiger Image-Name legt die Registry fest]] – Namen in der Compose-Datei

## Quellen

- Podman-Handbuch: [podman compose](https://docs.podman.io/en/latest/markdown/podman-compose.1.html)
- Podman-Handbuch: [podman system service](https://docs.podman.io/en/latest/markdown/podman-system-service.1.html)
