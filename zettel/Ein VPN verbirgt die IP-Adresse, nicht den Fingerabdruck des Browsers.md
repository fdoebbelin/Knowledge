---
id: 202612131305
title: Ein VPN verbirgt die IP-Adresse, nicht den Fingerabdruck des Browsers
type: zettel
tags:
  - sicherheit
  - web/grundlagen
created: 2026-12-13
---

Eine Webseite kann Besucher an zwei Merkmalen wiedererkennen, die nichts miteinander zu tun haben:

| Merkmal | Woher es kommt | Was dagegen hilft |
|---|---|---|
| IP-Adresse | aus der Verbindung | VPN oder Tor-Netzwerk |
| Fingerabdruck | aus dem Browser: Schriftarten, Fenstergröße, Zeitzone, Grafikausgabe | ein Browser, der diese Angaben vereinheitlicht |

Ein VPN tauscht nur die IP-Adresse aus. Der Browser liefert dahinter dieselben Angaben wie vorher und bleibt daran erkennbar. Umgekehrt ändert ein Browser mit Fingerprinting-Schutz nichts an der IP-Adresse. Der Anbieter des Mullvad Browsers schreibt über den Knopf „New identity“ ausdrücklich, dass die IP-Adresse dabei gleich bleibt.

Dazu kommt ein dritter Weg, gegen den beides nicht hilft: Wer sich anmeldet, sagt selbst, wer er ist.

Die Frage vor der Wahl eines Werkzeugs lautet deshalb: Welches der Merkmale soll verschwinden, und vor wem? Das VPN verschiebt das Vertrauen außerdem nur. Statt des Internetanbieters sieht nun der VPN-Anbieter, welche Server man anspricht.

## Verbindungen

- [[Gegen Fingerprinting hilft es, auszusehen wie alle anderen]] – wie der Schutz im Browser funktioniert
- [[Das Internet ist nicht das Web]] – dieselbe Trennung: Die IP-Adresse gehört zum Internet, der Fingerabdruck zum Web
- [[Web und Browser]] – Strukturzettel zu diesem Thema

## Quellen

- Mullvad: [Hard facts zum Mullvad Browser](https://mullvad.net/en/browser/hard-facts), [Häufige Fragen](https://mullvad.net/en/help/tag/mullvad-browser) (Anbieter eines VPN, also nicht neutral)
