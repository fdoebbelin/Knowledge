---
id: 202612271231
title: Jedes Gerät bekommt einen eigenen SSH-Schlüssel
type: zettel
tags:
  - ssh
  - sicherheit
created: 2026-12-27
---

Wer mit mehreren Rechnern und einem Telefon auf denselben Server will, könnte einen Schlüssel erzeugen und ihn auf alle Geräte kopieren. Bequemer ist es auf Dauer andersherum: **jedes Gerät erzeugt seinen eigenen Schlüssel**, und der Server kennt alle.

Das geht, weil `~/.ssh/authorized_keys` beliebig viele Schlüssel aufnimmt, einen je Zeile. Hosting-Dienste wie GitHub erlauben ebenso mehrere Schlüssel je Konto.

```bash
ssh-keygen -t ed25519 -C "laptop" -f ~/.ssh/id_ed25519_server
```

Der Kommentar hinter `-C` steht am Ende der Zeile im öffentlichen Schlüssel und sagt später, welche Zeile zu welchem Gerät gehört.

## Was man davon hat

- **Der private Schlüssel verlässt das Gerät nie.** Er wird nicht per Mail, Cloud oder USB-Stick verschoben.
- **Geht ein Gerät verloren**, löscht man eine Zeile. Alle anderen Geräte arbeiten unverändert weiter. Bei einem geteilten Schlüssel müsste man ihn überall austauschen.
- Auch auf Telefon oder Tablet erzeugt man den Schlüssel am besten in der App, die ihn benutzt, und trägt nur den öffentlichen Teil auf dem Server ein.

Die Angabe zu `authorized_keys` ist an der Handbuchseite von sshd geprüft.

## Verbindungen

- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – mit `IdentityFile` den Schlüssel je Verbindung wählen
- [[Ein gepushtes Geheimnis muss man austauschen]] – warum ein weitergereichter Schlüssel schwer wieder einzufangen ist
- [[GitHub nimmt für Git-Zugriffe kein Kontopasswort an]] – SSH-Schlüssel als ein Weg zu GitHub
- [[Der SSH-Agent von 1Password fehlt in der Flatpak-Fassung]] – wenn der Schlüssel im Passwortmanager liegen soll

## Quellen

- OpenSSH: [sshd(8)](https://man.openbsd.org/sshd.8), Abschnitt „AUTHORIZED_KEYS FILE FORMAT“
