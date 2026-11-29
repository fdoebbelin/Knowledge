---
id: 202611291619
title: Ein Pod gibt mehreren Containern ein gemeinsames Netzwerk
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
  - 02-Tech/Virtualization/Podman/02 LAMP Pod Setup mit Podman.md
---

Ein **Pod** fasst bei Podman mehrere Container zu einer Einheit zusammen, ein Begriff aus Kubernetes. Die Container eines Pods teilen sich den Netzwerk-Namespace. Untereinander erreichen sie sich deshalb über `localhost`, so als liefen ihre Programme auf demselben Rechner. Ein kleiner **Infra-Container** hält die gemeinsamen Namespaces zusammen.

Daraus folgt eine Regel: **Ports veröffentlicht der Pod, nicht der einzelne Container.** Man gibt sie beim Anlegen an, nachträglich lassen sie sich nicht ändern.

```bash
podman pod create --name web -p 127.0.0.1:8080:80
podman run -d --pod web --name webserver docker.io/library/nginx:alpine

# ein zweiter Container im Pod erreicht den ersten über localhost
podman run --rm --pod web docker.io/library/alpine wget -qO- http://localhost:80
```

Weil alle dasselbe Netzwerk benutzen, können zwei Container eines Pods nicht auf demselben Port lauschen.

## Verwalten

```bash
podman pod ps
podman pod stop web
podman pod start web
podman pod rm -f web
```

Einen Pod kann Podman als Kubernetes-YAML ausgeben (`podman kube generate web`) und aus solchem YAML wieder starten (`podman kube play datei.yaml`). `podman play kube` ist ein Alias dafür.

## Verbindungen

- [[In einem eigenen Netzwerk erreichen sich Container über ihren Namen]] – die losere Kopplung ohne gemeinsamen Pod
- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – was die Container hier gemeinsam haben
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – die Schreibweise der Port-Angabe

## Quellen

- Podman-Handbuch: [podman pod create](https://docs.podman.io/en/latest/markdown/podman-pod-create.1.html)
- Podman-Handbuch: [podman kube play](https://docs.podman.io/en/latest/markdown/podman-kube-play.1.html)
- Podman: [Basic Networking](https://github.com/containers/podman/blob/main/docs/tutorials/basic_networking.md)
