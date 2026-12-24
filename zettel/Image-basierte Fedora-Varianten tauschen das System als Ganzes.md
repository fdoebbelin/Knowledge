---
id: 202611291842
title: Image-basierte Fedora-Varianten tauschen das System als Ganzes
type: zettel
tags:
  - linux/atomic
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/Fedora Sway Atomic.md
---

Bei einem klassischen Linux ersetzt ein Update einzelne Pakete im laufenden System. **Fedora Atomic**, etwa Silverblue oder Sway Atomic, arbeitet anders: Das System ist ein zusammenhängender Stand, ein **Abbild**. Verwaltet wird es mit `rpm-ostree`.

- Ein Update bereitet ein **neues Deployment** vor, also ein zweites vollständiges Systemverzeichnis, und macht es zur Vorgabe für den nächsten Start. Wirksam wird es erst mit dem **Neustart**.
- `/usr` ist im Betrieb **nur lesbar** eingehängt.
- Das vorige Deployment bleibt vorhanden. Ein **Rollback** vertauscht beide.
- `/etc` und `/var` gehören zum einzelnen Rechner. Ein Rollback des Systems setzt sie nicht auf den alten Stand zurück.

```bash
rpm-ostree status       # vorhandene Deployments
rpm-ostree upgrade      # neuen Stand vorbereiten
rpm-ostree rollback     # zurück zum vorigen
```

Was man auf einem solchen System installieren will, braucht deshalb einen passenden Ort. Zusätzliche Pakete über das Abbild zu legen (**Layering**) ist möglich, aber nicht der erste Weg.

Die Entwickler von `rpm-ostree` nennen **bootc** als den Schwerpunkt der Weiterentwicklung.

## Verbindungen

- [[Ein image-basiertes System lässt sich als Fertighaus erklären]] – dasselbe für Menschen ohne IT-Hintergrund
- [[Ein angepinntes Deployment bleibt bei Updates erhalten]] – einen Stand länger als bis zum nächsten Update behalten
- [[Fedora 45 legt seine Paketquellen unter usr-share ab]] – auch die Paketquellen gehören jetzt zum Abbild
- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – wohin Software stattdessen gehört
- [[bootc aktualisiert das Betriebssystem als Container-Image]] – derselbe Gedanke mit Container-Images
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – Umgang mit zusätzlichen Paketen

## Quellen

- rpm-ostree: [Übersicht](https://coreos.github.io/rpm-ostree/)
- rpm-ostree: [Administrator Handbook](https://coreos.github.io/rpm-ostree/administrator-handbook/)
- OSTree: [Introduction](https://ostreedev.github.io/ostree/introduction/)
