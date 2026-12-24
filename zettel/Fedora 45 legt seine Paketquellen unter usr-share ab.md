---
id: 202612241608
title: Fedora 45 legt seine Paketquellen unter usr-share ab
type: zettel
tags:
  - linux
created: 2026-12-24
---

Nach dem Wechsel auf **Fedora 45** kann `/etc/yum.repos.d/` leer sein. Das ist kein Fehler: Die mitgelieferten Paketquellen liegen jetzt unter `/usr/share/dnf5/repos.d/`, die zugehörigen Schlüssel unter `/usr/share/pki/rpm-gpg`.

```bash
ls /usr/share/dnf5/repos.d/     # fedora.repo, fedora-updates.repo, …
ls /etc/yum.repos.d/            # nur noch eigene und fremde Quellen
```

dnf5 liest beide Verzeichnisse. Die Aufteilung folgt einem bekannten Muster: Unter `/usr` steht, was die Distribution liefert, unter `/etc`, was zum einzelnen Rechner gehört.

## Was beim Upgrade gilt

- Unveränderte Dateien ziehen nach `/usr` um.
- Eine **geänderte** Datei bleibt in `/etc` und ersetzt die mitgelieferte **vollständig**. Sie bekommt keine Aktualisierungen mehr. Solche Reste sollte man nach dem Upgrade durchsehen.
- Skripte, die `/etc/yum.repos.d/fedora.repo` bearbeiten, laufen ins Leere.

Auf zwei Rechnern mit Fedora 45 nachgesehen. Auf dem einen war `/etc/yum.repos.d/` leer, auf dem anderen lagen dort nur zusätzliche Quellen. Das Verhalten beim Upgrade stammt aus der Beschreibung der Änderung.

## Verbindungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – dieselbe Aufteilung zwischen Vorgabe und eigener Änderung
- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – warum `/usr` zum System und `/etc` zum Rechner gehört
- [[Das ffmpeg aus den Fedora-Quellen kann kein H.264 erzeugen]] – ein Grund, eine fremde Quelle einzutragen

## Quellen

- Fedora: [Relocate RPM repository configs to /usr](https://fedoraproject.org/wiki/Changes/RelocateRpmRepoConfigsToUsr)
- Handbuchseite `dnf5.conf(5)`, Einstellung `reposdir`
- Eigene Beobachtung, 2026-12-23 und 2026-12-24
