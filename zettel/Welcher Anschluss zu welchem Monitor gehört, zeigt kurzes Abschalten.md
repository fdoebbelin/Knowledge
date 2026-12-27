---
id: 202612271147
title: Welcher Anschluss zu welchem Monitor gehört, zeigt kurzes Abschalten
type: zettel
tags:
  - linux/sway
created: 2026-12-27
herkunft: 02-Tech/Linux/Fedora/2026-09-23 Monitoranordnung unter Sway konfigurieren.md
---

`swaymsg -t get_outputs` nennt die Ausgaben nach ihrem Anschluss: `HDMI-A-1`, `DP-2`, `VGA-1`. Wo der jeweilige Monitor auf dem Tisch steht, sagt der Name nicht. Auch die Kennung aus Hersteller, Modell und Seriennummer verrät das nicht, und bei baugleichen Geräten unterscheidet sie sich oft nur im letzten Zeichen.

Am schnellsten zeigt man es mit einem Blick: einen Anschluss für drei Sekunden dunkel schalten und sehen, welcher Monitor schwarz wird.

```bash
swaymsg output DP-2 power off; sleep 3; swaymsg output DP-2 power on
```

`power off` schaltet nur das Bild ab. Arbeitsflächen und Fenster bleiben auf der Ausgabe. `disable` würde die Ausgabe dagegen ganz abmelden und ihre Fenster auf andere Monitore verschieben.

Ältere Anleitungen schreiben `dpms off`. Das ist inzwischen ein veralteter Zweitname für `power`. Sway führt den Befehl noch aus, schreibt aber einen Hinweis ins Protokoll.

Den Befehl am besten in **einer** Zeile abschicken. Schaltet man aus Versehen genau den Monitor ab, auf dem das Terminal steht, schaltet sich das Bild nach drei Sekunden trotzdem wieder ein.

Am Handbuch und am Quelltext von Sway geprüft, nicht ausprobiert.

## Verbindungen

- [[Monitornamen in Sway und kanshi enthalten die Seriennummer]] – die andere Art, einen Monitor anzusprechen, und wann sie nicht hilft
- [[Monitorpositionen in Sway rechnen in logischen Pixeln]] – der nächste Schritt, wenn klar ist, welcher Monitor wo steht

## Quellen

- Sway-Handbuch [sway-output(5)](https://github.com/swaywm/sway/blob/master/sway/sway-output.5.scd), Einträge `power`, `disable` und `dpms`
- Sway-Quelltext: [`sway/commands/output/dpms.c`](https://github.com/swaywm/sway/blob/master/sway/commands/output/dpms.c), Stand 2026-12-27
