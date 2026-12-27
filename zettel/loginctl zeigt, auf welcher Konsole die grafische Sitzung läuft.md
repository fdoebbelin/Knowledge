---
id: 202612271149
title: loginctl zeigt, auf welcher Konsole die grafische Sitzung läuft
type: zettel
tags:
  - linux/systemd
created: 2026-12-27
herkunft: 02-Tech/Linux/Fedora/Hyprland Probleme, TTY-Hotkeys.md
---

Mit Strg+Alt+F1 bis F6 wechselt man zwischen den virtuellen Konsolen. Welche davon die grafische Sitzung trägt, ist **nicht fest**. Alte Anleitungen nennen F7, heute liegt sie oft auf F1 oder F2. Das hängt vom Anmeldebildschirm ab und davon, wie viele Sitzungen schon laufen.

Ein Beispiel aus der Altnotiz: F1 zeigte nur einen schwarzen Bildschirm mit blinkendem Cursor, F2 die grafische Sitzung und F3 eine Textanmeldung. Das war kein Fehler. Auf F1 lief der Anmeldebildschirm, die Sitzung bekam nach der Anmeldung die nächste freie Konsole.

## Nachsehen statt raten

```bash
loginctl list-sessions
loginctl show-session 2 -p Type -p Class -p VTNr
```

Die erste Zeile listet alle Sitzungen mit Benutzer, Sitz und Konsole (`TTY`). Die zweite zeigt für eine Sitzung, ob sie grafisch läuft (`Type=wayland`) und auf welcher Konsole (`VTNr`).

Nicht jede Zeile ist eine Anmeldung. Sitzungen der Klasse `manager` gehören seit systemd 256 zum Dienste-Manager des Benutzers (`user@.service`), Sitzungen der Klasse `greeter` zum Anmeldebildschirm.

## Zurück zur Sitzung

Aus einer Textkonsole holt `loginctl activate 2` die Sitzung mit dieser Nummer wieder in den Vordergrund. Das klappt auch, wenn man die Taste nicht weiß oder sie auf einem Laptop zusätzlich Fn braucht. Bleibt der Bildschirm danach schwarz, ist vielleicht der Compositor abgestürzt. Was mit der Sitzung los ist, zeigt `loginctl show-session 2 -p State`: `active` (im Vordergrund), `online` (läuft im Hintergrund) oder `closing` (wird gerade beendet).

An den Handbuchseiten von systemd geprüft, nicht ausprobiert. Die Belegung der Tasten im Beispiel stammt aus einem CachyOS-System.

## Verbindungen

- [[Nur ein Display-Manager kann aktiviert sein]] – den Anmeldebildschirm wechseln und über eine Textkonsole zurück
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – der Dienste-Manager des Benutzers, der hier als eigene Sitzung auftaucht
- [[Der Anmeldebildschirm kennt die Einstellungen der Sitzung nicht]] – was auf der Konsole des Anmeldebildschirms läuft

## Quellen

- Handbuchseiten [loginctl(1)](https://www.freedesktop.org/software/systemd/man/latest/loginctl.html) (`list-sessions`, `show-session`, `activate`), [pam_systemd(8)](https://www.freedesktop.org/software/systemd/man/latest/pam_systemd.html) (Sitzungsklassen) und [org.freedesktop.login1(5)](https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.login1.html) (Eigenschaften `Type`, `Class`, `VTNr`, `State`)
