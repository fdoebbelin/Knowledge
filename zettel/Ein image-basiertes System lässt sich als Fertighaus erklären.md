---
id: 202612241619
title: Ein image-basiertes System lässt sich als Fertighaus erklären
type: zettel
tags:
  - linux/atomic
created: 2026-12-24
---

Wer keinen IT-Hintergrund hat, versteht ein image-basiertes System am besten über ein Bild, das die ganze Erklärung trägt:

- Ein **gewöhnliches** System ist ein Haus, an dem ständig gebaut wird. Nach Jahren weiß niemand mehr genau, was hinter den Wänden steckt, und kein Haus gleicht dem anderen.
- Ein **image-basiertes** System ist ein Fertighaus. Es wird im Werk gebaut und geprüft und dann als Ganzes hingestellt. Soll sich etwas ändern, baut das Werk ein neues. Das alte bleibt noch eine Weile stehen.

Container-Technik kommt als **Rezept und Fabrik** hinzu: Eine Textdatei beschreibt, was hineingehört, ein Rechner baut daraus das fertige Paket.

## Was das Bild gut erklärt

| Eigenschaft | im Bild |
|---|---|
| Aufbau ist nachlesbar | steht im Rezept, nicht im Kopf einer Person |
| Update ganz oder gar nicht | ein halbes Haus wird nicht geliefert |
| Rückweg | wieder ins alte Haus ziehen |
| eigene Dateien bleiben | die Möbel ziehen mit um |

## Wo es hinkt

- **Der Schutz ist begrenzt.** Fest ist nur das Haus. Einstellungen unter `/etc`, Daten unter `/var` und das Home bleiben beschreibbar. Ein Schadprogramm kann sich dort festsetzen, und ein Neustart entfernt es nicht.
- **Gleich sind die Häuser nur im Rohbau.** Einstellungen und Daten unterscheiden sich weiter von Rechner zu Rechner.
- **Das Rezept allein liefert nicht immer dasselbe.** Neu gebaut enthält es neuere Zutaten. Gleich ist das fertige Paket, das an alle verteilt wird.

Ein durchgehendes Bild bleibt eher hängen als viele wechselnde. Die Grenzen sollte man trotzdem nennen, vor allem die erste, sonst entsteht ein falsches Gefühl von Sicherheit.

## Verbindungen

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – dasselbe technisch
- [[bootc aktualisiert das Betriebssystem als Container-Image]] – was unter `/etc` und `/var` geschieht
- [[podman build holt ein neueres Basis-Image nur mit --pull]] – warum gleiche Rezepte verschiedene Ergebnisse haben
- [[Ein Anfängerkurs legt auch fest, was nicht vorkommt]] – das Weglassen als bewusste Entscheidung

## Quellen

- Eigener Erklärtext, 2026-09-09
