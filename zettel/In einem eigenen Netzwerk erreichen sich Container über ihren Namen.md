---
id: 202611291620
title: In einem eigenen Netzwerk erreichen sich Container über ihren Namen
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Sollen mehrere Container miteinander reden, legt man für sie ein **eigenes Netzwerk** an. Darin löst ein DNS-Dienst die Namen der Container auf:

```bash
podman network create netz
podman run -d --name webserver --network netz docker.io/library/nginx:alpine
podman run --rm --network netz docker.io/library/alpine wget -qO- http://webserver
```

Ports muss man dafür nicht veröffentlichen. Das braucht es nur, wenn jemand von außerhalb des Netzwerks zugreifen soll.

## Warum nicht das Standardnetzwerk?

Darauf kann man sich nicht verlassen:

- Das Standardnetzwerk namens `podman` löst **keine Namen** auf.
- Rootless benutzt Podman seit Version 5.0 standardmäßig **pasta**. Ohne zusätzliche Konfiguration erreichen sich die Container dabei nicht gegenseitig.

Die Namensauflösung gibt es bei Netzwerken mit dem Treiber `bridge`, dem üblichen Fall bei `podman network create`. `podman network ls` listet die Netzwerke, `podman network inspect netz` zeigt die Einzelheiten.

## Verbindungen

- [[Ein Pod gibt mehreren Containern ein gemeinsames Netzwerk]] – engere Kopplung über `localhost`
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – der Zugang von außen
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – der Betrieb, in dem pasta zum Einsatz kommt

## Quellen

- Podman: [Basic Networking](https://github.com/containers/podman/blob/main/docs/tutorials/basic_networking.md)
- Podman: [Rootless-Einschränkungen](https://github.com/containers/podman/blob/main/rootless.md)
- Podman-Handbuch: [podman network create](https://docs.podman.io/en/latest/markdown/podman-network-create.1.html)
