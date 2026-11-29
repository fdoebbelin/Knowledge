---
id: 202611291709
title: Ein Proxy-Gerät macht den Port einer Instanz über den Host erreichbar
type: zettel
tags:
  - container/incus
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
---

Instanzen an der Incus-Bridge haben Adressen in einem eigenen Netz. Soll ein Dienst darin über den Host erreichbar sein, fügt man ein **Proxy-Gerät** hinzu. Es nimmt Verbindungen an einer Adresse des Hosts an und leitet sie in die Instanz:

```bash
incus config device add test webport proxy \
  listen=tcp:127.0.0.1:8080 connect=tcp:127.0.0.1:80
```

| Angabe | gilt (in der Voreinstellung `bind=host`) |
|---|---|
| `listen` | auf dem **Host** |
| `connect` | in der **Instanz** |

`127.0.0.1` in `connect` meint also die Instanz selbst. Entfernt wird das Gerät mit `incus config device remove test webport`.

## Wer darf zugreifen?

`listen=tcp:127.0.0.1:…` lässt nur den eigenen Rechner zu. Mit `0.0.0.0` lauscht der Proxy auf der Platzhalteradresse für alle IPv4-Adressen. Der Dienst ist dann auch von außen erreichbar, soweit Netz und Firewall das zulassen. Das sollte eine bewusste Wahl sein.

## Eigene Adresse im LAN

Mit **macvlan** bekommt eine Instanz eine eigene Adresse im Netz, ein Proxy ist dann nicht nötig. Dafür gilt eine Einschränkung: **Host und Instanz können sich darüber nicht erreichen**, auch wenn beide das Gateway erreichen.

## Verbindungen

- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – dasselbe Anliegen bei Docker, mit anderer Voreinstellung
- [[Wer Incus voll steuern darf, braucht dasselbe Vertrauen wie root]] – wer solche Geräte anlegen darf

## Quellen

- Incus-Dokumentation: [Proxy-Gerät](https://linuxcontainers.org/incus/docs/main/reference/devices_proxy/)
- Incus-Dokumentation: [macvlan-Netzwerk](https://linuxcontainers.org/incus/docs/main/reference/network_macvlan/)
