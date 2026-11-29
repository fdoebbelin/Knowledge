---
id: 202611291705
title: Wer Incus voll steuern darf, braucht dasselbe Vertrauen wie root
type: zettel
tags:
  - container/incus
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/Incus auf CachyOS – Detaillierter Leitfaden.md
---

Mitglieder der Gruppe **`incus-admin`** haben die **volle Kontrolle über Incus**. Dasselbe gilt für jeden Zugriff über den lokalen Unix-Socket des Dienstes. Wer das darf, kann unter anderem beliebige Pfade und Geräte des Hosts in eine Instanz hängen. Solchen Zugriff gibt man deshalb nur Personen, denen man auch root auf dem Rechner anvertrauen würde.

Es ist verlockend, sich in die Gruppe aufzunehmen, nur um `sudo` zu sparen. Man vergibt damit weit mehr als Bequemlichkeit. Für manche Distributionen beschreibt die Dokumentation zusätzlich eine Gruppe `incus` mit eingeschränktem Zugriff.

## Zugriff über das Netz

Von Haus aus hört Incus nur auf den lokalen Socket. Die Einstellung `core.https_address` öffnet die API zusätzlich über das Netz. Die Sicherheitshinweise empfehlen, dabei **eine bestimmte Adresse** anzugeben statt eine beliebige des Rechners:

```bash
incus config set core.https_address=127.0.0.1:8443    # nur dieser Rechner
```

Eine Angabe ohne Adresse wie `:8443` ist nicht auf den eigenen Rechner beschränkt, auch wenn man sie nur über `localhost` aufruft. Wer sich über das Netz verbinden darf, wird mit Client-Zertifikaten oder Token zugelassen, alternativ über OpenID Connect.

## Verbindungen

- [[Wer den Docker-Daemon steuern darf, hat praktisch Root-Rechte]] – dieselbe Lage bei Docker
- [[Ein eingehängtes Host-Verzeichnis braucht in Containern passende Benutzer-IDs]] – das Einhängen, das diese Rechte ermöglichen
- [[Ein offenes Kontrollpanel eines Agenten gibt seine Zugangsdaten preis]] – Verwaltungsschnittstellen gehören nicht offen ins Netz

## Quellen

- Incus-Dokumentation: [Security](https://linuxcontainers.org/incus/docs/main/explanation/security/)
- Incus-Dokumentation: [Installing](https://linuxcontainers.org/incus/docs/main/installing/)
- Incus-Dokumentation: [Server freigeben](https://linuxcontainers.org/incus/docs/main/howto/server_expose/)
- Incus-Dokumentation: [Authentication](https://linuxcontainers.org/incus/docs/main/authentication/)
