---
id: 202611291608
title: docker run legt einen neuen Container an, start und exec nutzen einen vorhandenen
type: zettel
tags:
  - container/docker
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Docker/Alpine Linux Container.md
---

Drei Befehle sehen ähnlich aus, tun aber Verschiedenes:

| Befehl | arbeitet mit | Wirkung |
|---|---|---|
| `docker run` | einem Image | legt einen **neuen** Container an und startet ihn |
| `docker start` | einem gestoppten Container | startet **denselben** wieder |
| `docker exec` | einem laufenden Container | führt darin einen **zusätzlichen** Befehl aus |

Ein Beispiel mit dem kleinen Image von Alpine Linux:

```bash
docker run -it --name alpine alpine sh   # anlegen, mit Shell starten
docker start -ai alpine                  # nach dem Beenden wieder hinein
docker exec -it alpine sh                # zweite Shell, während er läuft
docker ps -a                             # alle Container, auch gestoppte
```

`-i` hält die Eingabe offen, `-t` stellt ein Terminal bereit. Bei `start` verbindet `-a` die Ausgabe mit dem eigenen Terminal. `exec` funktioniert nur, solange der Hauptprozess des Containers läuft.

Ein häufiger Irrtum: Wer nach dem Beenden erneut `docker run` aufruft, bekommt nicht seinen alten Container zurück. Ohne die Option `--name` entsteht einfach ein weiterer. Mit demselben Namen wie im Beispiel scheitert der Aufruf, weil der Name schon vergeben ist.

## Verbindungen

- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – was beim erneuten Starten erhalten bleibt
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – eine Angabe, die man beim `run` macht
- [[Podman kommt ohne zentralen Daemon aus]] – Podman kennt diese Befehle ebenfalls

## Quellen

- Docker-Dokumentation: [docker container run](https://docs.docker.com/reference/cli/docker/container/run/)
- Docker-Dokumentation: [docker container start](https://docs.docker.com/reference/cli/docker/container/start/)
- Docker-Dokumentation: [docker container exec](https://docs.docker.com/reference/cli/docker/container/exec/)
