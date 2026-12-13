---
id: 202612132154
title: Eine tmpfiles-Regel verlinkt Konfiguration aus dem Image nach var
type: zettel
tags:
  - linux/atomic
  - linux/systemd
created: 2026-12-13
---

Manche Programme lesen ihre Konfiguration aus `/var/lib/…`. Bei einem selbst gebauten bootc-Image ist das ein Problem: `/var` gehört dem laufenden System, und Änderungen daran kommen mit einem Update nicht an.

Die Lösung trennt Inhalt und Ort. Die Datei liegt im Image unter `/usr`, wo jedes Update sie erneuert. In `/var` steht nur eine Verknüpfung darauf, die **systemd-tmpfiles** beim Start anlegt:

```text
# /usr/lib/tmpfiles.d/beispiel.conf
L+ /var/lib/beispiel/config.toml - - - - /usr/share/beispiel/config.toml
```

## L oder L+

| Typ | an der Stelle liegt schon eine Datei |
|---|---|
| `L` | sie bleibt, es entsteht keine Verknüpfung |
| `L+` | sie wird gelöscht und durch die Verknüpfung ersetzt |

`L+` setzt also die Fassung aus dem Image durch. Örtliche Änderungen an dieser Datei gehen dabei **ohne Nachfrage** verloren. Wer sie behalten will, nimmt `L`.

Eine Folge haben beide: Unter `/usr` ist die Datei auf einem image-basierten System schreibgeschützt. Ein Programm, das seine Konfiguration selbst ändern will, kann das über die Verknüpfung nicht.

## Ausprobieren

Regeln lassen sich gefahrlos in einem Testverzeichnis prüfen, ohne das System zu ändern:

```bash
systemd-tmpfiles --root=<testverzeichnis> --create beispiel.conf
```

So ist auch der Unterschied zwischen `L` und `L+` getestet. In einem gebauten Image ist die Regel nicht erprobt.

## Verbindungen

- [[Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an]] – dasselbe Werkzeug für Verzeichnisse
- [[bootc aktualisiert das Betriebssystem als Container-Image]] – wie sich `/var` bei Updates verhält

## Quellen

- Handbuchseite `tmpfiles.d(5)`
- Eigener Test, 2026-12-13
