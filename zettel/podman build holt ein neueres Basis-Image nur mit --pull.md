---
id: 202612151108
title: podman build holt ein neueres Basis-Image nur mit --pull
type: zettel
tags:
  - container/podman
created: 2026-12-15
---

Ein Containerfile baut auf einem Basis-Image auf, zum Beispiel:

```dockerfile
FROM quay.io/fedora-ostree-desktops/sway-atomic:44
```

Liegt dieses Image schon lokal vor, nimmt `podman build` die lokale Kopie. Voreingestellt ist `--pull=missing`: Geladen wird nur, was fehlt. Ein Neubau, der eigentlich die neuesten Updates des Basis-Images mitbringen soll, baut deshalb still auf dem alten Stand auf. Eine Fehlermeldung gibt es nicht, das Ergebnis ist nur veraltet. Wie alt, hängt davon ab, wann auf dem jeweiligen Rechner zuletzt geladen wurde.

## Abhilfe

Entweder das Basis-Image vor dem Bau ausdrücklich holen:

```bash
podman pull quay.io/fedora-ostree-desktops/sway-atomic:44
```

oder beim Bau nachsehen lassen:

```bash
podman build --pull=always -t <image> .
```

`--pull` ohne Wert bedeutet ebenfalls `always`. Mit `--pull=newer` lädt podman nur, wenn die Registry ein neueres Image hat. In ein Build-Skript gehört eins davon fest hinein.

Wann ein Image gebaut wurde, zeigt:

```bash
podman image inspect <image> --format '{{.Created}}'
```

Die Voreinstellung ist an `podman build --help` geprüft (Podman 5.8, 2026-12-15). Aufgefallen ist das Verhalten beim Bau eines eigenen Images auf Basis von Fedora Sway Atomic 44.

## Verbindungen

- [[Ein vollständiger Image-Name legt die Registry fest]] – woher `podman pull` das Image holt
- [[Multi-Stage-Builds lassen Bauwerkzeuge aus dem fertigen Image heraus]] – jede `FROM`-Zeile hat dasselbe Verhalten
- [[bootc aktualisiert das Betriebssystem als Container-Image]] – wofür man ein eigenes Image auf Basis von Sway Atomic baut
- [[podman auto-update erneuert dafür gekennzeichnete Container]] – das Gegenstück für laufende Container

## Quellen

- Hilfetext von `podman build` (Podman 5.8.4)
