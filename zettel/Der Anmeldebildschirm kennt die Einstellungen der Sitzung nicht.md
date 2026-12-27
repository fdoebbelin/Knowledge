---
id: 202612241607
title: Der Anmeldebildschirm kennt die Einstellungen der Sitzung nicht
type: zettel
tags:
  - linux/wayland
created: 2026-12-24
herkunft: 02-Tech/Linux/SDDM Login an Hyprland & Noctalia anpassen.md
---

Der grafische Anmeldebildschirm läuft, **bevor** sich jemand angemeldet hat. Er ist ein eigenes Programm mit eigenem Benutzer und liest keine Dateien aus dem Home. Was man in Sway eingestellt hat, gilt dort nicht: Monitoranordnung, Skalierung, Farben, Hintergrundbild.

Auffällig wird das bei mehreren Monitoren. Ein Greeter für greetd ordnete drei Bildschirme nach den Namen der Anschlüsse an, nicht nach ihrem Platz auf dem Tisch. Die Maus wechselte dadurch an der falschen Stelle.

## Eigens einstellen

Am Beispiel des Noctalia Greeters, der seine Einstellungen aus `/var/lib/noctalia-greeter/greeter.toml` liest:

```toml
[keyboard]
layout = "de"

[output]
layout = "HDMI-A-1:0,0; DP-1:1280,0"
scales = "HDMI-A-1:1.5; DP-1:1.5"
```

- **Positionen** sind logische Pixel, also nach der Skalierung.
- **Tastatur:** Ohne Eintrag sucht dieser Greeter laut Dokumentation in der Systemkonfiguration, etwa in `/etc/vconsole.conf`. Bei einer falschen Belegung passt das eingetippte Passwort nicht, deshalb trägt man sie besser fest ein.
- **Aussehen:** Manche Greeter übernehmen es auf Befehl vom Desktop, hier mit `noctalia msg greeter-sync`. Das ist eine Kopie. Nach einer Änderung am Desktop muss man sie erneuern, sofern keine Automatik eingerichtet ist.
- **Mauszeiger:** Fehlt er oder sieht er anders aus als im Desktop, kennt der Greeter das Cursor-Theme nicht. greetd startet ihn mit einer knappen Umgebung, also ohne das `XCURSOR_THEME` der Sitzung. Ein Theme, das nur im eigenen Home liegt, kann er gar nicht lesen. Hier setzt man es unter `[cursor]` mit `theme` und `size`. Der Name muss genau wie der Ordner heißen, der den Unterordner `cursors/` enthält. Dasselbe Problem kennen andere Anmeldebildschirme; SDDM hat dafür laut Altnotiz `CursorTheme=` in seiner Konfiguration.

Anordnung und Abgleich sind auf Fedora 45 mit Version 1.7.3 ausprobiert, der Mauszeiger nur nach der Dokumentation beschrieben (2026-12-27). Andere Anmeldebildschirme haben andere Dateien, die Trennung ist dieselbe.

## Verbindungen

- [[Nur ein Display-Manager kann aktiviert sein]] – den Anmeldebildschirm wechseln
- [[Monitorpositionen in Sway rechnen in logischen Pixeln]] – die Positionen ausrechnen
- [[Eine tmpfiles-Regel verlinkt Konfiguration aus dem Image nach var]] – die Datei in einem eigenen Image mitliefern
- [[Der Display-Manager bestimmt mit, welchen PATH die Sitzung bekommt]] – die umgekehrte Richtung: was der Anmeldebildschirm der Sitzung mitgibt

## Quellen

- Noctalia Greeter: [Displays](https://docs.noctalia.dev/greeter/displays/), [Keyboard and cursor](https://docs.noctalia.dev/greeter/input/), [Sync](https://docs.noctalia.dev/greeter/sync/)
- Eigene Beobachtung, 2026-12-22
