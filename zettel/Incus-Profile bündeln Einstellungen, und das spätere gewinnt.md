---
id: 202611291707
title: Incus-Profile bündeln Einstellungen, und das spätere gewinnt
type: zettel
tags:
  - container/incus
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
---

Ein **Profil** ist ein benanntes Bündel aus Einstellungen und Geräten, das man auf viele Instanzen anwendet. Das Profil `default` bringt Netzwerkkarte und Wurzelplatte mit. Es gilt automatisch, wenn man **kein** Profil angibt, und lässt sich weder umbenennen noch entfernen.

Mehrere Profile gelten **in der angegebenen Reihenfolge**. Setzen zwei denselben Schlüssel, gewinnt das spätere. Was an der Instanz selbst eingestellt ist, hat Vorrang vor allen Profilen.

```bash
incus profile create klein
incus profile edit klein                      # öffnet die YAML-Beschreibung
incus launch images:alpine/edge test --profile default --profile klein
```

```yaml
config:
  limits.cpu: "2"
  limits.memory: 1GiB
```

## Nachträglich zuweisen

| Befehl | Wirkung |
|---|---|
| `incus profile add test klein` | **hängt** ein Profil an |
| `incus profile assign test default,klein` | **ersetzt** die ganze Liste |

## Ressourcen begrenzen

| Schlüssel | begrenzt |
|---|---|
| `limits.cpu` | Anzahl oder Auswahl der Prozessoren |
| `limits.memory` | Arbeitsspeicher |
| `limits.memory.enforce: soft` | nur Container: darf die Grenze überschreiten, solange Speicher frei ist (Vorgabe: `hard`) |
| `limits.read`, `limits.write` am Plattengerät | Durchsatz in Byte pro Sekunde oder IOPS |
| `limits.ingress`, `limits.egress` an der Netzwerkkarte | Bandbreite in **Bit** pro Sekunde |

Was eine Instanz gerade verbraucht, zeigt `incus top`.

## Verbindungen

- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – die Grundlage der Grenzen bei Containern
- [[Incus verwaltet Container und virtuelle Maschinen mit einem Werkzeug]] – Profile gelten für Instanzen aller Art, manche Schlüssel nur für eine

## Quellen

- Incus-Dokumentation: [Profiles](https://linuxcontainers.org/incus/docs/main/profiles/)
- Incus-Dokumentation: [incus profile](https://linuxcontainers.org/incus/docs/main/reference/manpages/incus/profile/)
- Incus-Dokumentation: [Instance options](https://linuxcontainers.org/incus/docs/main/reference/instance_options/)
