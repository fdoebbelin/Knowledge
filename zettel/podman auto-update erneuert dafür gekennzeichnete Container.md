---
id: 202611291627
title: podman auto-update erneuert dafür gekennzeichnete Container
type: zettel
tags:
  - container/podman
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

`podman auto-update` prüft, ob es für laufende Container neuere Images gibt, holt sie und startet die betroffenen Dienste neu. Es fasst nur an, was dafür gekennzeichnet ist. Drei Bedingungen:

1. Der Container ist gekennzeichnet, in Quadlet mit `AutoUpdate=registry` unter `[Container]`, sonst mit dem Label `io.containers.autoupdate=registry`.
2. Das Image ist mit **vollständigem Namen** angegeben.
3. Der Container läuft **in einer systemd-Unit**.

```bash
podman auto-update --dry-run                       # nur prüfen, nichts ändern
podman auto-update                                 # jetzt aktualisieren
systemctl --user enable --now podman-auto-update.timer
```

Der Timer löst die Prüfung standardmäßig täglich um Mitternacht aus.

## Rückfall

Scheitert nach dem Update der Neustart, kehrt Podman standardmäßig zum vorigen Image zurück. Ob ein Dienst wirklich funktioniert, erkennt das am zuverlässigsten, wenn der Container seine Bereitschaft an systemd meldet (SDNOTIFY). Ein Programm, das startet und dann fehlerhaft arbeitet, wird sonst nicht unbedingt bemerkt.

Automatische Updates bringen neue Versionen ohne Rückfrage auf den Rechner. Bei Diensten mit wichtigen Daten sollte man das gegen den Nutzen abwägen.

## Verbindungen

- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – die übliche Art, die Bedingungen zu erfüllen
- [[Ein vollständiger Image-Name legt die Registry fest]] – eine der Bedingungen
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – damit der Timer auch ohne Sitzung läuft

## Quellen

- Podman-Handbuch: [podman auto-update](https://docs.podman.io/en/latest/markdown/podman-auto-update.1.html)
