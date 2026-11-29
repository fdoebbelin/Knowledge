---
id: 202611291628
title: Compose-Dateien laufen auch mit Podman
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

In einer reinen Podman-Umgebung ist Compose **nicht erforderlich**. Der übliche Weg für dauerhaft laufende Container ist **Quadlet**. Compose lohnt sich dort, wo es schon eine Compose-Datei gibt: bei einem fremden Projekt, im Team mit Docker-Nutzern oder wenn Compose selbst Lernstoff ist.

## Ohne Compose

| Bedarf | Bordmittel von Podman |
|---|---|
| Dauerbetrieb mit Autostart | Quadlet: `.container`-Dateien als systemd-Dienste |
| Container verbinden | eigenes Netzwerk oder Pod, in Quadlet `.network` und `.pod` |
| alles in einer YAML-Datei beschreiben | `podman kube play` mit Kubernetes-YAML, in Quadlet `.kube` |

Wer von Compose umsteigt, überträgt die Datei von Hand. Das ist mehr als eine Umbenennung.

## Vorhandene Compose-Dateien nutzen

```bash
podman compose up -d
```

Der Befehl ist nur eine **dünne Hülle**: Die eigentliche Arbeit macht ein externes Programm, etwa `docker-compose` oder `podman-compose`. Eines davon muss dafür vorhanden sein. Zum Standardablauf gehört es nicht. Sind beide da, hat `docker-compose` Vorrang. Wie gut eine Datei funktioniert, hängt also davon ab, welches Programm dahintersteht.

Alternativ spricht ein Docker-Werkzeug die zur Docker-API passende Schnittstelle von Podman an (Bash-Schreibweise):

```bash
systemctl --user start podman.socket
export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock
docker-compose up -d
```

In Compose-Dateien gehören vollständige Image-Namen, dann ist nicht offen, aus welcher Registry sie kommen.

## Verbindungen

- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – der übliche Weg ohne Compose
- [[Ein Pod gibt mehreren Containern ein gemeinsames Netzwerk]] – mehrere Container zusammen, auch als Kubernetes-YAML
- [[In einem eigenen Netzwerk erreichen sich Container über ihren Namen]] – die Verbindung, die Compose sonst herstellt
- [[docker compose up --build baut die Images mit Cache neu]] – Verhalten von Compose beim Bauen
- [[Ein vollständiger Image-Name legt die Registry fest]] – Namen in der Compose-Datei

## Quellen

- Podman-Handbuch: [podman compose](https://docs.podman.io/en/latest/markdown/podman-compose.1.html)
- Podman-Handbuch: [podman system service](https://docs.podman.io/en/latest/markdown/podman-system-service.1.html)
- Podman-Handbuch: [podman kube play](https://docs.podman.io/en/latest/markdown/podman-kube-play.1.html)
- Podman-Handbuch: [podman-systemd.unit](https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html)
