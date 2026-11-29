---
id: 202611291611
title: Podman kommt ohne zentralen Daemon aus
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft: 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
---

Docker arbeitet nach dem Client-Server-Prinzip: Der Befehl `docker` schickt Aufträge an den Dienst `dockerd`, der dauerhaft läuft und die Container verwaltet. In der üblichen Installation läuft er als root. **Podman** ist dagegen **daemonless**. Es gibt keinen zentralen Dienst, über den alle Container laufen müssen.

Ganz ohne Begleiter ist ein Podman-Container trotzdem nicht. Für jeden gibt es einen kleinen Überwachungsprozess, **conmon**. Er löst sich von dem Prozess, der ihn gestartet hat, und startet selbst die OCI-Runtime (meist `crun` oder `runc`). Der Container hängt also an seinem conmon und nicht direkt am `podman`-Befehl. Deshalb kann er weiterlaufen, wenn dieser längst beendet ist.

Die Folgen:

- Es gibt keinen gemeinsamen Dienst, dessen Ausfall alle Container zugleich trifft.
- Ein normaler Benutzer kann Podman ohne besondere Rechte benutzen.
- Für den Dauerbetrieb muss etwas anderes die Container starten und überwachen, unter Linux meist systemd.

Die Befehle ähneln denen von Docker weitgehend. Unterschiede gibt es dennoch, etwa beim Umgang mit Compose.

## Verbindungen

- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – wie Podman ohne root auskommt
- [[Wer den Docker-Daemon steuern darf, hat praktisch Root-Rechte]] – das Risiko eines zentralen Dienstes mit root-Rechten
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – warum Images beider Werkzeuge zusammenpassen

## Quellen

- Podman-Handbuch: [podman(1)](https://docs.podman.io/en/latest/markdown/podman.1.html)
- [conmon](https://github.com/containers/conmon)
- Docker-Dokumentation: [Docker Engine security](https://docs.docker.com/engine/security/)
