---
id: 202611291623
title: Ein vollständiger Image-Name legt die Registry fest
type: zettel
tags:
  - container/podman
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Ein Kurzname wie `alpine` sagt nicht, von welchem Server das Image kommen soll. Ein **vollständiger Name** nennt ihn mit:

```text
docker.io/library/alpine
└──┬────┘ └──┬──┘ └─┬──┘
Registry   Bereich  Image
```

Für Kurznamen sucht Podman in den Registries, die in `registries.conf` unter `unqualified-search-registries` stehen, in der angegebenen Reihenfolge. Je nach Einstellung (`short-name-mode`) und festgelegten Aliasen wählt es selbst oder fragt nach.

## Das Risiko

Mit Kurznamen besteht immer die Gefahr, ein **untergeschobenes Image** zu bekommen: Wer in einer früher durchsuchten Registry ein Image gleichen Namens ablegt, kann an die Stelle des gemeinten treten. Die Dokumentation empfiehlt deshalb vollständige Namen samt Registry, und in die Suchliste nur Registries, denen man ganz vertraut.

Auch ein vollständiger Name mit Tag kann später auf einen anderen Inhalt zeigen. Wer genau einen Stand will, gibt den **Digest** an (`name@sha256:…`).

Ob zwei Tags gerade denselben Stand meinen, etwa `stable` und eine feste Versionsnummer, zeigt der Vergleich ihrer Digests. Das Image wird dafür nicht heruntergeladen:

```bash
skopeo inspect --format '{{.Digest}}' docker://<image>:stable
skopeo inspect --format '{{.Digest}}' docker://<image>:<version>
```

Vollständige Namen sind besonders in Dateien wichtig, die ohne Aufsicht laufen, etwa in Compose- und Quadlet-Dateien.

## Verbindungen

- [[Layer-Digests im Manifest und diffIDs lassen sich nicht vergleichen]] – weitere Prüfsummen an einem Image
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – wie Images über Registries verteilt werden
- [[podman auto-update erneuert dafür gekennzeichnete Container]] – verlangt den vollständigen Namen
- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – eine Datei, in die der Name gehört

## Quellen

- [containers-registries.conf(5)](https://github.com/containers/container-libs/blob/main/image/docs/containers-registries.conf.5.md)
