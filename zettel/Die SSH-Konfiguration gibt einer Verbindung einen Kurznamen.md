---
id: 202611291545
title: Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen
type: zettel
tags:
  - ssh
created: 2026-11-29
herkunft: 02-Tech/Git/ssh config.md
---

In `~/.ssh/config` lassen sich Rechnername, Benutzer, Port und Schlüssel einer Verbindung unter einem kurzen Namen zusammenfassen:

```text
Host werkstatt
  HostName server.example.com
  User anna
  Port 2222
  IdentityFile ~/.ssh/id_ed25519

Host *
  ServerAliveInterval 120
```

Danach genügt `ssh werkstatt`. Der Name gilt auch für Programme, die SSH benutzen, etwa als Adresse eines Git-Remotes: `werkstatt:/srv/git/projekt.git`.

| Angabe | Bedeutung |
|---|---|
| `Host` | Name oder Muster, für das der Block gilt |
| `HostName` | tatsächliche Adresse des Rechners |
| `User`, `Port` | Anmeldename und Port |
| `IdentityFile` | zu verwendender privater Schlüssel |
| `ServerAliveInterval` | nach so vielen Sekunden Stille beim Server nachfragen, hält Verbindungen offen |

## Reihenfolge

Passen mehrere Blöcke, gilt für jede Angabe der **zuerst gefundene** Wert (bei `IdentityFile` werden mehrere Einträge gesammelt). Deshalb stehen spezielle Blöcke oben und allgemeine Vorgaben unter `Host *` am Ende.

Was SSH für einen Namen tatsächlich verwendet, zeigt `ssh -G werkstatt`, ohne eine Verbindung aufzubauen.

## Verbindungen

- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – hier verkürzt der Name die Remote-Adresse
- [[GitHub nimmt für Git-Zugriffe kein Kontopasswort an]] – SSH-Schlüssel als einer der beiden Wege zu GitHub
- [[Jedes Gerät bekommt einen eigenen SSH-Schlüssel]] – welcher Schlüssel in `IdentityFile` gehört

## Quellen

- OpenBSD-Handbuch: [ssh_config](https://man.openbsd.org/ssh_config)
