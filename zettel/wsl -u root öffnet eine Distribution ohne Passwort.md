---
id: 202612271241
title: wsl -u root öffnet eine Distribution ohne Passwort
type: zettel
tags:
  - windows/wsl
  - sicherheit
created: 2026-12-27
---

Unter WSL fragt der Weg von Windows aus nach keinem Linux-Passwort. Wer den Befehl `wsl` aufrufen darf, kann jeden Benutzer der Distribution wählen, auch `root`:

```powershell
wsl -d FedoraLinux-44 -u root
```

`-d` wählt die Distribution, ohne die Angabe gilt die voreingestellte. `-u` (lang `--user`) nennt den Benutzer.

## Ein Passwort zurücksetzen

Das ist der vorgesehene Ausweg, wenn das Passwort des eigenen Benutzers vergessen ist oder `sudo` es nicht mehr annimmt:

```powershell
wsl -d FedoraLinux-44 -u root
passwd benutzername
exit
```

## Was daraus folgt

Eine WSL-Distribution gehört zu einem Windows-Konto und lässt sich nicht mit anderen Konten teilen. Wer dieses Konto benutzt, hat damit auch root in der Distribution. Ein starkes Linux-Passwort schützt also nur innerhalb der Linux-Sitzung, zum Beispiel davor, dass ein Programm sich mit `sudo` mehr Rechte holt. Gegen jemanden, der am Windows-Konto sitzt, schützt es nicht.

Getestet unter Windows 11 mit Fedora 44: `whoami` gab nach `wsl -d FedoraLinux-44 -u root` `root` aus, ohne nach einem Passwort zu fragen. Die Schritte zum Zurücksetzen sind an der Dokumentation von Microsoft geprüft.

## Verbindungen

- [[Unter Windows gibt es die Sandbox von Claude Code nur in WSL 2]] – was die Grenze zwischen Windows und WSL schützt und was nicht
- [[Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen]] – wie Windows und WSL zusammenarbeiten

## Quellen

- Microsoft Learn: [Set up a WSL development environment](https://learn.microsoft.com/en-us/windows/wsl/setup/environment), Abschnitt „Set up your Linux username and password“; [Basic commands for WSL](https://learn.microsoft.com/en-us/windows/wsl/basic-commands), „Run as a specific user“
- Eigener Test, 2026-12-27
