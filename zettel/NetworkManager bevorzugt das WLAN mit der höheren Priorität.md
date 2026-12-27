---
id: 202612270751
title: NetworkManager bevorzugt das WLAN mit der höheren Priorität
type: zettel
tags:
  - linux/netzwerk
created: 2026-12-27
---

Sind mehrere bekannte Netze in Reichweite, wählt NetworkManager das mit der höchsten `autoconnect-priority`. Der Standard ist 0, erlaubt sind −999 bis 999. Bei gleichem Wert gewinnt das zuletzt benutzte.

Damit lässt sich der Hotspot eines Handys als **Notlösung** einrichten: Er bekommt eine Zahl unter 0 und wird beim automatischen Verbinden nur genommen, wenn kein anderes bekanntes Netz da ist.

```bash
nmcli connection modify mein-hotspot \
  connection.autoconnect yes \
  connection.autoconnect-priority -10 \
  connection.metered yes
```

`metered` kennzeichnet die Verbindung als getaktet. Programme, die darauf achten, halten sich dann mit großen Downloads zurück.

```bash
nmcli -f NAME,AUTOCONNECT,AUTOCONNECT-PRIORITY connection show
```

## Zurück geht es nicht von selbst

Die Priorität zählt nur, solange die WLAN-Karte **nicht verbunden** ist. Eine aktive Verbindung ersetzt NetworkManager nie, auch wenn ein höher eingestuftes Netz auftaucht. Zurück ins Heimnetz kommt man von Hand oder indem man den Hotspot ausschaltet:

```bash
nmcli connection up <heimnetz>
```

Damit der Rechner den Hotspot überhaupt sieht, muss das Handy ihn aussenden. Beim iPhone gehört dazu der Schalter „Zugriff für andere erlauben“. Gibt es Probleme, nennt Apple außerdem „Kompatibilität maximieren“.

Die Angaben folgen der Handbuchseite von NetworkManager 1.58. Mit einem Hotspot ausprobiert ist das nicht.

## Verbindungen

- [[kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres]] – eine andere Art, unter mehreren passenden Profilen auszuwählen
- [[Das Internet ist nicht das Web]] – die Schicht, um die es hier geht

## Quellen

- NetworkManager: [nm-settings-nmcli](https://networkmanager.dev/docs/api/latest/nm-settings-nmcli.html)
- Apple: [If Personal Hotspot isn't working](https://support.apple.com/en-us/119837)
