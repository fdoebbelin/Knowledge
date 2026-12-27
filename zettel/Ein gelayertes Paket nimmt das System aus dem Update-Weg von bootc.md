---
id: 202612271220
title: Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc
type: zettel
tags:
  - linux/atomic
created: 2026-12-27
---

Auf einem System, das einem bootc-Image folgt, funktioniert `rpm-ostree install` weiterhin. bootc und rpm-ostree benutzen denselben Unterbau. Der Preis zeigt sich beim nächsten Update: Sobald das System auf diese Weise verändert ist, **bricht `bootc upgrade` mit einem Fehler ab**. bootc versteht den veränderten Stand nicht und weigert sich, ihn zu aktualisieren.

Dasselbe gilt für andere Änderungen am Rechner selbst, etwa ein lokal neu erzeugtes initramfs mit `rpm-ostree initramfs --enable`. Ausgenommen sind Kernelargumente: `rpm-ostree kargs` verträgt sich mit Updates über bootc.

## Was daraus folgt

- Updates laufen danach nur noch über `rpm-ostree upgrade`. Ein Teil der Rechner wird dann anders verwaltet als der Rest.
- Was alle Rechner brauchen, gehört ins Containerfile des Images, nicht auf den einzelnen Rechner.
- Zum bloßen Ausprobieren gibt es transiente Wege, die nach dem Neustart verschwinden.
- Ob ein Rechner betroffen ist, zeigt `bootc status`: Gelayerte Deployments tragen das Merkmal `incompatible`.

Die bootc-Entwickler nennen das ausdrücklich eine harte Linie: Der Zustand des Systems soll aus dem Container-Image kommen.

An der Dokumentation von bootc geprüft, nicht ausprobiert.

## Verbindungen

- [[Ein transient installiertes Paket verschwindet aus usr, aber nicht aus etc und var]] – der Weg zum Ausprobieren ohne Layering
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – ein gelayertes System wieder sauber bekommen
- [[bootc status zeigt, ob ein System schon einem Container-Image folgt]] – wie man den Zustand erkennt
- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – wohin Software stattdessen gehört

## Quellen

- bootc: [Relationship with other projects](https://bootc.dev/bootc/bootc-relationships.7.html), Abschnitt „Client side changes“; [bootc-status(8)](https://bootc.dev/bootc/man/bootc-status.8.html)
