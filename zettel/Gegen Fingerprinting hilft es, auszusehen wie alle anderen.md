---
id: 202612131306
title: Gegen Fingerprinting hilft es, auszusehen wie alle anderen
type: zettel
tags:
  - sicherheit
  - web/grundlagen
created: 2026-12-13
---

Beim Fingerprinting setzt eine Webseite viele harmlose Angaben des Browsers zusammen, bis die Kombination fast einmalig ist. Naheliegend wäre, den eigenen Browser möglichst stark abzusichern. Das kann nach hinten losgehen: Eine seltene Mischung aus Erweiterungen und Einstellungen ist selbst ein Merkmal.

Der Tor Browser und der Mullvad Browser gehen deshalb den umgekehrten Weg. Alle Nutzer sollen möglichst gleich aussehen, damit einer in der Menge verschwindet. Dafür sorgen unter anderem:

- gleiche Voreinstellungen für alle,
- eine eingeschränkte Auswahl an Schriftarten,
- Letterboxing: Die Seite bekommt nur gerundete Fenstergrößen zu sehen und hat dafür einen Rand.

Ganz gleich sind sie nicht: Mullvad spricht von einem fast identischen Fingerabdruck, und das nur innerhalb desselben Betriebssystems. Der Mullvad Browser ist laut Anbieter ein „Tor-developed browser“, verbindet sich aber nicht über das Tor-Netzwerk.

## Der Preis

Der Schutz hält nur, solange man nichts verändert. Der Anbieter rät von eigenen Einstellungen und von zusätzlichen Erweiterungen ab, denn beides kann den Browser wieder unterscheidbar machen. Die mitgelieferten Erweiterungen uBlock Origin und NoScript sollen bleiben, weil sie alle haben. Und je kleiner die Gruppe der Nutzer ist, desto weniger verbirgt die Menge.

Das passt zum Nachschlagen ohne Anmeldung. Für den Alltag mit Konten, Passwortmanager und eigenen Erweiterungen ist ein anderer Browser praktischer. Vollkommen ist der Schutz nicht, der Anbieter selbst schreibt „we're not perfect“.

Ein zweiter Ansatz ist, einzelne Angaben zufällig zu verfälschen, sodass sie je Website und je Sitzung anders ausfallen. So hat es Brave 2020 für den eigenen Browser beschrieben.

## Verbindungen

- [[Ein VPN verbirgt die IP-Adresse, nicht den Fingerabdruck des Browsers]] – warum das VPN diese Aufgabe nicht übernimmt
- [[Web und Browser]] – Strukturzettel zu diesem Thema

## Quellen

- Mullvad: [Hard facts zum Mullvad Browser](https://mullvad.net/en/browser/hard-facts), [Produktseite](https://mullvad.net/en/browser/mullvad-browser), [Häufige Fragen](https://mullvad.net/en/help/tag/mullvad-browser) (Herstellerangaben)
- Brave: [Fingerprint randomization](https://brave.com/privacy-updates/3-fingerprint-randomization/), 2020 (Herstellerangabe, heutiger Stand nicht geprüft)
