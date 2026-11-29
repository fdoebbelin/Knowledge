---
id: 202611291610
title: docker compose up --build baut die Images mit Cache neu
type: zettel
tags:
  - container/docker
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Docker/Rebuild images.md
---

`docker compose up --build` baut die Images, bevor es die Container startet. Dabei darf der Build-Cache benutzt werden. Die Option erzwingt also den Build-Schritt, aber nicht, dass jede Schicht neu entsteht. Wer wirklich von vorn bauen will, braucht andere Optionen:

| Befehl | Wirkung |
|---|---|
| `docker compose up --build` | vor dem Start bauen, mit Cache |
| `docker compose up --build web` | dasselbe, gezielt für den Dienst `web` |
| `docker compose build --no-cache` | bauen, ohne den Cache zu benutzen |
| `docker compose build --pull` | immer versuchen, ein neueres Basis-Image zu holen |

## Container neu erzeugen

```bash
docker compose up --build --force-recreate
```

`--force-recreate` betrifft die **Container**: Sie werden neu erzeugt, auch wenn sich weder Konfiguration noch Image geändert haben. Eingehängte Volumes bleiben dabei erhalten. Vom Build-Cache ist in ihrer Beschreibung keine Rede; um ihn zu umgehen, gibt es `--no-cache`.

Die Schreibweise `docker-compose` mit Bindestrich stammt von der ersten Generation des Werkzeugs. Heute ist Compose ein Unterbefehl von `docker`.

## Verbindungen

- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – warum Daten in Volumes das Neuerzeugen überstehen
- [[docker run legt einen neuen Container an, start und exec nutzen einen vorhandenen]] – neu erzeugen oder weiterverwenden bei einzelnen Containern

## Quellen

- Docker-Dokumentation: [docker compose up](https://docs.docker.com/reference/cli/docker/compose/up/)
- Docker-Dokumentation: [docker compose build](https://docs.docker.com/reference/cli/docker/compose/build/)
