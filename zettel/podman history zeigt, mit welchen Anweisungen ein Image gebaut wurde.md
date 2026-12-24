---
id: 202612241600
title: podman history zeigt, mit welchen Anweisungen ein Image gebaut wurde
type: zettel
tags:
  - container/podman
created: 2026-12-24
---

Liegt ein Image vor, aber kein Containerfile mehr, hilft das Image selbst weiter. Beim Bauen schreibt Podman jede Anweisung in die Konfiguration des Images:

```bash
podman history --no-trunc --format '{{.CreatedBy}}' <image>
```

```text
/bin/sh -c rpm -q bash
/bin/sh -c echo hallo > /hallo.txt
```

Die neueste Anweisung steht oben. Auch Schritte, die **keine Datei ändern**, tauchen auf, etwa eine Prüfung mit `rpm -q`. Am Dateisystem allein wären sie nicht zu erkennen. Passt ein vermutetes Containerfile auch in solchen Zeilen, spricht viel dafür, dass es das richtige ist.

## Grenzen

- Bei `COPY` steht nicht, welchen Inhalt die Dateien im Build-Ordner hatten.
- `--squash` und `--squash-all` fassen Schichten zusammen, die eigenen `RUN`-Zeilen bleiben trotzdem lesbar. Mit `--squash-all` fehlen aber die Einträge des Basis-Images.
- Werte aus `--build-arg` stehen **im Klartext** in der Historie, wenn eine `RUN`-Anweisung danach folgt: `|1 STUFE=geheim /bin/sh -c …`. Ein Passwort gehört deshalb nie in ein Build-Argument.

## Besser: die Herkunft gleich mitgeben

Zwei genormte Labels sagen später, aus welchem Quellstand das Image stammt:

```bash
podman build \
  --label org.opencontainers.image.source=<adresse des repositorys> \
  --label org.opencontainers.image.revision=$(git rev-parse HEAD) \
  -t <image> .
podman image inspect <image> --format '{{json .Labels}}'
```

Getestet mit Podman 6.2.1 an kleinen Testimages.

## Verbindungen

- [[Layer-Digests im Manifest und diffIDs lassen sich nicht vergleichen]] – der zweite Weg, die Verwandtschaft zweier Images zu prüfen
- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – was eine Schicht ist
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – warum ein mit `sudo` gebautes Image ohne `sudo` nicht zu finden ist
- [[Ein gepushtes Geheimnis muss man austauschen]] – gilt ebenso für ein veröffentlichtes Image

## Quellen

- Handbuchseiten `podman-history(1)` und `podman-build(1)`
- Eigener Test, 2026-12-24
