---
id: 202611291606
title: Die OCI-Standards machen Images zwischen Werkzeugen austauschbar
type: zettel
tags:
  - container
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Die **Open Container Initiative** (OCI) legt offene Standards für Container fest. Docker, CoreOS und weitere Unternehmen haben sie am 22. Juni 2015 ins Leben gerufen. Sie führt drei Spezifikationen:

| Spezifikation | regelt |
|---|---|
| Image | wie ein Container-Image aufgebaut ist |
| Runtime | wie aus einem entpackten Image ein laufender Container wird |
| Distribution | wie Images über eine Registry verteilt werden |

Weil sich die Werkzeuge an dieselben Formate halten, ist man nicht an eines gebunden. Ein mit Docker gebautes Image lässt sich in eine Registry laden und etwa mit Podman ausführen. Auch die Programme, die am Ende den Container starten (**OCI-Runtimes** wie `runc` oder `crun`), sind dadurch austauschbar.

Der Standard betrifft Image, Start und Verteilung. Bedienung und Zusatzfunktionen der Werkzeuge können sich trotzdem unterscheiden.

## Verbindungen

- [[Podman kommt ohne zentralen Daemon aus]] – ein anderes Werkzeug für dieselben Images
- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – der Aufbau aus Schichten
- [[bootc aktualisiert das Betriebssystem als Container-Image]] – dasselbe Format für ein ganzes Betriebssystem

## Quellen

- Open Container Initiative: [About](https://opencontainers.org/about/overview/)
