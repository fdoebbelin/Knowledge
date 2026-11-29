---
id: 202611291613
title: Wer den Docker-Daemon steuern darf, hat praktisch Root-Rechte
type: zettel
tags:
  - container/docker
  - sicherheit
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/Docker/als normale Benutzer ausführen.md
---

Der Docker-Daemon läuft in der üblichen Installation als root. Wer ihm Aufträge geben darf, kann ihn Dinge tun lassen, die er selbst nicht dürfte. So lässt sich ein Container starten, in dem das ganze Dateisystem des Hosts eingehängt ist, und darin als root verändern.

Unter Linux erlaubt die Mitgliedschaft in der Gruppe `docker`, Docker ohne `sudo` zu benutzen. Die Dokumentation sagt dazu ausdrücklich, dass die Gruppe **Rechte auf root-Niveau** verleiht. Sie ist also keine Komfortfunktion ohne Folgen. Aufgenommen wird nur, wem man auch root anvertrauen würde.

## Unter Windows

Docker Desktop kennt die Gruppe `docker-users`. Nur ihre Mitglieder erreichen die Schnittstelle zu einem Hilfsdienst mit höheren Rechten:

```powershell
net localgroup docker-users BENUTZERNAME /add   # als Administrator
```

Die Änderung wirkt nach erneutem Anmelden. Die Lage ist hier differenzierter als unter Linux: root in der Linux-VM von Docker Desktop macht niemanden zum Windows-Administrator. Sind bei der Installation aber **Windows-Container** aktiviert, können sich Mitglieder von `docker-users` laut Dokumentation zum Administrator des Hosts machen.

## Abhilfe

Stärker trennt der **Rootless-Modus** von Docker oder der Betrieb in einer virtuellen Maschine.

## Verbindungen

- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – wie Rootless-Betrieb die Rechte begrenzt
- [[Podman kommt ohne zentralen Daemon aus]] – ein Aufbau ohne zentralen Dienst
- [[additionalDirectories gibt Claude Code nur Dateizugriff]] – dieselbe Frage andernorts: welche Rechte eine Freigabe wirklich gibt

## Quellen

- Docker-Dokumentation: [Docker Engine security](https://docs.docker.com/engine/security/)
- Docker-Dokumentation: [Post-installation steps for Linux](https://docs.docker.com/engine/install/linux-postinstall/)
- Docker-Dokumentation: [Windows permission requirements](https://docs.docker.com/desktop/setup/install/windows-permission-requirements/)
