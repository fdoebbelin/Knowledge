---
id: 202612241602
title: Die Größen in podman images zählen gemeinsame Schichten mehrfach
type: zettel
tags:
  - container/podman
created: 2026-12-24
---

`podman images` zeigt zu jedem Image die Gesamtgröße aller Schichten. Viele Images teilen sich aber Schichten, vor allem die des Basis-Images. Diese liegen nur **einmal** auf der Platte. Die Zahlen zusammenzuzählen ergibt deshalb zu viel.

Was wirklich dahintersteckt, zeigt:

```bash
podman system df -v
```

```text
TAG  SIZE     SHARED SIZE  UNIQUE SIZE
1    1.103GB  1.103GB      40.77kB
sq1  1.103GB  1.103GB      41.36kB
```

Diese beiden Images entstanden aus derselben Basis. Löscht man eines, werden rund 40 kB frei und nicht 1,1 GB. `UNIQUE SIZE` ist der Wert, auf den es beim Aufräumen ankommt. Auch die Angabe `RECLAIMABLE` in der Kurzfassung kann laut Handbuch zu hoch sein.

## Beim Aufräumen

- Der Platz wird erst frei, wenn das **letzte** Image geht, das die Schicht benutzt, oft also das Basis-Image.
- Images von `sudo podman` liegen in einem getrennten Speicher. `sudo podman system df` zeigt sie.
- `podman image prune -a` entfernt alle Images ohne Container. Vorher die Liste ansehen.

Beobachtet auf einem Rechner mit selbst gebauten Systemabbildern: Zwei Builds mit angezeigten 6,6 und 6,7 GB brachten beim Löschen zusammen 3 GB, die Basis-Images danach 9 GB und der Speicher von root noch einmal 13 GB. Die installierten Systemstände blieben unberührt, denn ostree bewahrt sie außerhalb des Podman-Speichers auf.

## Verbindungen

- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – der Aufbau aus Schichten
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – warum es zwei Speicher gibt
- [[Eine einzelne Flatpak-App kann eine ganze Laufzeitumgebung festhalten]] – dasselbe Muster bei Flatpak
- [[Ein angepinntes Deployment bleibt bei Updates erhalten]] – der andere Platzverbraucher auf image-basierten Systemen

## Quellen

- Handbuchseite `podman-system-df(1)`
- Eigener Test mit Podman 6.2.1, 2026-12-24; Beobachtung beim Aufräumen, 2026-12-23
