---
id: 202612241601
title: Layer-Digests im Manifest und diffIDs lassen sich nicht vergleichen
type: zettel
tags:
  - container
created: 2026-12-24
---

Ob ein Image auf einem bestimmten Basis-Image aufbaut, zeigt der Vergleich der Schichten: Die Schichten der Basis müssen am Anfang der Liste stehen. Dabei gibt es zwei Sorten von Prüfsummen, die leicht verwechselt werden.

| Prüfsumme | berechnet aus | steht in |
|---|---|---|
| Layer-Digest | der **komprimierten** Schicht, wie sie übertragen wird | Manifest |
| diffID | der **unkomprimierten** Schicht | Konfiguration des Images |

Für ein und dieselbe Schicht sind das verschiedene Werte. Ein Beispiel mit einem Image, das nur eine Schicht hat:

```bash
skopeo inspect docker://<image> | jq .Layers                          # 6916b882…
skopeo inspect --config docker://<image> | jq .rootfs.diff_ids        # 2c9dbab3…
podman image inspect <image> | jq '.[0].RootFS.Layers'                # 2c9dbab3…
```

Podman nennt lokal die diffIDs, obwohl das Feld `Layers` heißt. Wer es mit `.Layers` aus `skopeo inspect` vergleicht, findet nie eine Übereinstimmung und hält verwandte Images für fremd. Richtig ist `skopeo inspect --config` mit `.rootfs.diff_ids`.

## Ein Fehlschlag beweist nichts

Zeigt ein beweglicher Tag wie `:44` inzwischen auf einen neueren Stand, weichen die Schichten ab, obwohl das Image damals darauf gebaut wurde. Eindeutig ist der Vergleich nur mit dem Digest, der beim Bauen galt.

Getestet mit skopeo 1.25.1 und Podman 6.2.1.

## Verbindungen

- [[podman history zeigt, mit welchen Anweisungen ein Image gebaut wurde]] – die Anweisungen lesen, statt Schichten zu vergleichen
- [[Ein vollständiger Image-Name legt die Registry fest]] – Tag und Digest
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – woher Manifest und Konfiguration stammen

## Quellen

- OCI: [Image Configuration](https://github.com/opencontainers/image-spec/blob/main/config.md)
- Eigener Test, 2026-12-24
