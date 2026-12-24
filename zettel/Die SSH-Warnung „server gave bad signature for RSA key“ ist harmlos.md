---
id: 202612241254
title: Die SSH-Warnung „server gave bad signature for RSA key“ ist harmlos
type: zettel
tags:
  - ssh
created: 2026-12-24
---

Nach einem erfolgreichen Login meldet `ssh` bei manchen Servern:

```text
client_global_hostkeys_prove_confirm: server gave bad signature for RSA key 0: incorrect signature
```

Die Verbindung steht trotzdem, und die Anmeldung war sicher.

## Woher die Meldung kommt

Mit der Option `UpdateHostKeys` nimmt OpenSSH nach der Anmeldung weitere Hostschlüssel an, die der Server mitteilt, und trägt sie in `known_hosts` ein. So kann ein Server später den Schlüssel wechseln, ohne dass die Warnung vor einem fremden Host erscheint. Der Server muss dabei beweisen, dass er die Schlüssel besitzt, und signiert dazu eine Antwort. Manche Server signieren für den RSA-Schlüssel in einem veralteten Format. Der Client lehnt diese Signatur ab und übernimmt den zusätzlichen Schlüssel nicht. Mehr passiert nicht.

## Abhilfe

Für diesen Server die Abfrage abschalten, in `~/.ssh/config`:

```text
Host meinserver
    UpdateHostKeys no
```

Danach erscheint die Meldung nicht mehr. Den Hostschlüssel, mit dem man sich verbindet, prüft `ssh` weiterhin.

Beobachtet am Webspace eines großen deutschen Hosters (Dezember 2026): Die Meldung kam bei jedem Login, mit `UpdateHostKeys no` nicht mehr.

## Verbindungen

- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – die Datei, in der die Option eingetragen wird
- [[Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze]] – noch eine Eigenheit fremder Server

## Quellen

- Handbuchseite `ssh_config(5)`, Option `UpdateHostKeys` (OpenSSH 10.6)
