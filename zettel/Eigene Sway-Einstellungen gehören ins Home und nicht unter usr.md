---
id: 202611291844
title: Eigene Sway-Einstellungen gehören ins Home und nicht unter usr
type: zettel
tags:
  - linux/atomic
  - linux/sway
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/Fedora Sway Atomic.md
---

Die Sway-Konfiguration von Fedora bindet kleine Dateien aus drei Verzeichnissen ein:

| Rang | Verzeichnis | für |
|---|---|---|
| niedrig | `/usr/share/sway/config.d/` | mitgelieferte Vorgaben |
| mittel | `/etc/sway/config.d/` | den ganzen Rechner |
| hoch | `~/.config/sway/config.d/` | den eigenen Benutzer |

Unter `$XDG_CONFIG_HOME` liegt das dritte Verzeichnis, wenn die Variable gesetzt ist.

Ein Hilfsskript namens `layered-include` sammelt die `*.conf`-Dateien ein. Entscheidend ist der **Dateiname**: Kommt derselbe Name mehrfach vor, wird nur die Datei mit dem höchsten Rang geladen. Danach lädt Sway alle übrig gebliebenen nach Namen sortiert.

## Praktisch

- **Ergänzen:** eine Datei mit neuem Namen in `~/.config/sway/config.d/` anlegen.
- **Ersetzen:** eine Datei mit demselben Namen wie die Vorgabe anlegen. Sie ersetzt diese **ganz**, nicht nur einzelne Zeilen.

Unter `/usr` ändert man nichts. Auf Fedora Atomic ist es schreibgeschützt und kommt mit jedem Update neu aus dem Abbild.

## Eigene Hauptkonfiguration

Legt man `~/.config/sway/config` an, benutzt Sway diese Datei statt der unter `/etc/sway/`. Fehlt darin die Zeile mit `layered-include`, werden die Verzeichnisse oben nicht mehr eingelesen.

Beschrieben ist die Vorlage im Repository von Fedora (Stand November 2026). Was auf dem eigenen Rechner gilt, steht in der installierten Konfiguration.

## Verbindungen

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – warum Änderungen unter `/usr` keinen Platz haben
- [[logind bestimmt, was beim Zuklappen eines Notebooks passiert]] – ein anderer Dienst mit demselben Muster aus ergänzenden Dateien
- [[In Sway gehört die Titelleiste zum Rahmen]] – ein Beispiel für eine eigene Einstellung
- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – Fensterregeln, die in einer solchen Datei stehen

## Quellen

- Fedora Sway: [sway-config-fedora](https://gitlab.com/fedora/sigs/sway/sway-config-fedora) (`sway/config.in`, `scripts/sway/layered-include`)
- Sway-Handbuch: [sway(1)](https://github.com/swaywm/sway/blob/master/sway/sway.1.scd)
