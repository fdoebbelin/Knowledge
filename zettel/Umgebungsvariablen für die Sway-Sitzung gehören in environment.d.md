---
id: 202612221216
title: Umgebungsvariablen für die Sway-Sitzung gehören in environment.d
type: zettel
tags:
  - linux/sway
  - linux/systemd
created: 2026-12-22
---

Eine Variable aus `~/.bashrc` gilt nur in Shells. Programme, die Sway über eine Tastenkombination, eine Leiste oder ein Startmenü öffnet, bekommen sie normalerweise nicht. Für die ganze Sitzung legt man eine Datei unter `~/.config/environment.d/` an:

```ini
# ~/.config/environment.d/90-terminal.conf
TERMINAL=foot
```

Zwei Stellen lesen dieses Verzeichnis:

- **systemd** gibt die Variablen an Dienste des Benutzers weiter.
- **`start-sway`**, das Startskript von Fedora, wertet dieselben Dateien vor dem Start von Sway aus. Damit erbt sie auch alles, was Sway startet.

Außerdem liest das Skript `/etc/sway/environment` und `~/.config/sway/environment`. Dorthin gehört, was nur für Sway gelten soll.

Das Skript läuft nur beim Anmelden. Eine Änderung wirkt deshalb erst nach **Ab- und Anmelden**, `swaymsg reload` genügt nicht. Startet man Sway ohne `start-sway`, entfällt der zweite Weg.

Die Dateien enthalten nur Zuweisungen und müssen auf `.conf` enden. Eine Zahl am Anfang des Namens legt die Reihenfolge fest.

## Beispiel TERMINAL

Manche Programme starten ein Terminal und richten sich dabei nach `$TERMINAL`. Die Oberfläche Noctalia 5 probiert ohne die Variable eine feste Liste durch und nimmt das erste vorhandene Terminal. Sway selbst richtet sich nicht danach: Seine Tastenbelegung benutzt `$term` aus der eigenen Konfiguration.

Gelesen in `start-sway` aus `sway-config-fedora` 0.4.3 auf Fedora 44. Auf Fedora 45 bestätigt: Ein in `environment.d` ergänzter `PATH` galt nach neuer Anmeldung in Sway und in den daraus gestarteten Programmen (2026-12-22). Mitgelieferte Dateien eines eigenen Images liegen unter `/usr/lib/environment.d/`.

## Verbindungen

- [[Der Display-Manager bestimmt mit, welchen PATH die Sitzung bekommt]] – ein Fall, in dem ohne diese Datei Programme fehlen
- [[Eine Sway-Variable muss vor der Tastenbelegung gesetzt sein]] – `$term` in der Konfiguration ist keine Umgebungsvariable
- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – wo die übrigen eigenen Dateien liegen
- [[Nushell führt die Skripte aus profile.d nicht aus]] – ein anderer Grund, warum eine Variable fehlt
- [[Sway und Wayland]] – Strukturzettel zu diesem Thema

## Quellen

- Handbuchseite [environment.d(5)](https://www.freedesktop.org/software/systemd/man/latest/environment.d.html)
- Fedora Sway: [sway-config-fedora](https://gitlab.com/fedora/sigs/sway/sway-config-fedora) (`start-sway`)
