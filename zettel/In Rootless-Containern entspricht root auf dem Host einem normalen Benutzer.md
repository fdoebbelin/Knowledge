---
id: 202611291612
title: In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer
type: zettel
tags:
  - container/podman
  - sicherheit
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Startet ein normaler Benutzer einen Container mit Podman, läuft dieser **rootless**. Möglich macht das ein **User-Namespace**: Benutzer-IDs im Container werden auf andere IDs auf dem Host abgebildet.

- `root` (UID 0) im Container ist auf dem Host **der aufrufende Benutzer**.
- Die übrigen IDs im Container kommen aus einem Bereich untergeordneter IDs, der dem Benutzer zugeteilt ist.

Die Bereiche stehen in `/etc/subuid` und `/etc/subgid`, je Zeile in der Form `Benutzer:erste ID:Anzahl`. Um die Zuordnung einzurichten, benutzt Podman die Hilfsprogramme `newuidmap` und `newgidmap`.

## Was das bringt

Prozesse, die im Container als root laufen, haben auf dem Host nicht dessen Rechte. Gelangt ein Angreifer aus dem Container heraus, stehen ihm von dieser Seite nur die Möglichkeiten des Benutzers offen. Das ist immer noch viel: alles, worauf dieser Benutzer zugreifen kann. Gegen Lücken im gemeinsamen Kernel hilft die Abbildung allein nicht.

Podman lässt sich auch als root betreiben. Rootless ist es dann, wenn man es als normaler Benutzer aufruft.

## Getrennter Speicher

Beide Betriebsarten führen ihre eigenen Images, Container und Volumes:

| Aufruf | Speicherort (Voreinstellung) |
|---|---|
| als normaler Benutzer | `~/.local/share/containers/storage` |
| als root | `/var/lib/containers/storage` |

Ein Image, das man ohne `sudo` geholt hat, findet `sudo podman` deshalb nicht, und umgekehrt.

## Verbindungen

- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – der User-Namespace in der Reihe der anderen
- [[Podman kommt ohne zentralen Daemon aus]] – deshalb braucht es keinen Dienst mit root-Rechten
- [[Wer den Docker-Daemon steuern darf, hat praktisch Root-Rechte]] – der Gegenfall

## Quellen

- Podman: [Rootless-Tutorial](https://github.com/containers/podman/blob/main/docs/tutorials/rootless_tutorial.md)
- Linux-Handbuch: [newuidmap(1)](https://man7.org/linux/man-pages/man1/newuidmap.1.html)
- Podman-Handbuch: [podman(1)](https://docs.podman.io/en/latest/markdown/podman.1.html)
