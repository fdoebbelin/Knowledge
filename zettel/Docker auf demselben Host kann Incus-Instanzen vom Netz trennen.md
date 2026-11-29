---
id: 202611291706
title: Docker auf demselben Host kann Incus-Instanzen vom Netz trennen
type: zettel
tags:
  - container/incus
  - container/docker
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
---

Laufen Docker und Incus auf demselben Rechner, haben die Incus-Instanzen oft Netzprobleme, obwohl bei Incus alles richtig eingestellt ist.

Die Ursache liegt in den Firewall-Regeln: Docker setzt die globale Voreinstellung für **weitergeleiteten Verkehr** (`FORWARD`) auf Verwerfen. Pakete zwischen der Incus-Bridge und dem übrigen Netz sind aber weitergeleiteter Verkehr.

## Auswege

Die Incus-Dokumentation nennt mehrere:

| Ausweg | Idee |
|---|---|
| Docker entfernen | laut Dokumentation der einfachste Weg |
| Docker die Voreinstellung lassen | Option `ip-forward-no-drop` in `daemon.json` |
| Weiterleitung vorab einschalten | `net.ipv4.conf.all.forwarding=1` dauerhaft setzen |
| gezielte Ausnahmen | Regeln für `incusbr0` in der Kette `DOCKER-USER` |

Die Einzelheiten stehen in der verlinkten Anleitung. Regeln, die man von Hand setzt, müssen einen Neustart überdauern, sonst kehrt der Fehler zurück.

## Verbindungen

- [[Incus braucht auf Fedora Atomic ein zusätzliches Paket und eine Firewall-Freigabe]] – die andere Firewall-Hürde
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – Docker greift für sein Netzwerk in die Firewall ein

## Quellen

- Incus-Dokumentation: [Firewall und Docker](https://linuxcontainers.org/incus/docs/main/howto/network_bridge_firewalld/)
