---
id: 202611291624
title: Rootless-Container öffnen standardmäßig keine Ports unter 1024
type: zettel
tags:
  - container/podman
  - linux
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Linux behält die Ports unter 1024 standardmäßig privilegierten Prozessen vor. Rootless Podman läuft mit den Rechten eines normalen Benutzers. Ein Aufruf wie `-p 80:80` scheitert deshalb.

## Der einfache Weg

Einen höheren Port auf dem Host nehmen. Im Container darf der Dienst weiter auf Port 80 lauschen:

```bash
podman run -d -p 8080:80 docker.io/library/nginx:alpine
```

## Die Grenze senken

Muss es wirklich Port 80 sein, lässt sich die Kernel-Einstellung `net.ipv4.ip_unprivileged_port_start` herabsetzen. Sie nennt den ersten Port, den auch unprivilegierte Prozesse öffnen dürfen:

```bash
echo "net.ipv4.ip_unprivileged_port_start=80" | sudo tee /etc/sysctl.d/99-rootless-ports.conf
sudo sysctl --system
```

Die Einstellung hängt nicht an Podman oder an einem Benutzer, sondern am Netzwerk-Namespace. Auf dem Host gesetzt, dürfen dort also **alle** unprivilegierten Prozesse die Ports ab 80 öffnen. Das sollte eine bewusste Entscheidung sein.

## Verbindungen

- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – Host-Port und Container-Port sind verschieden wählbar
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – warum root im Container hier nicht hilft

## Quellen

- Podman: [Rootless-Einschränkungen](https://github.com/containers/podman/blob/main/rootless.md)
- Linux-Kernel-Dokumentation: [IP Sysctl](https://docs.kernel.org/networking/ip-sysctl.html)
