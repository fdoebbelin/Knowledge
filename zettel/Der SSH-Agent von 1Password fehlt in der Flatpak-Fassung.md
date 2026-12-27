---
id: 202612271232
title: Der SSH-Agent von 1Password fehlt in der Flatpak-Fassung
type: zettel
tags:
  - ssh
  - linux/flatpak
created: 2026-12-27
---

1Password kann SSH-Schlüssel nicht nur speichern, sondern auch als SSH-Agent bereitstellen: `ssh` und `git` fragen dann 1Password nach dem Schlüssel, und der private Teil liegt nie als Datei auf der Platte.

Unter Linux gilt das nur für die gewöhnlich installierte Fassung. Laut Dokumentation funktioniert der Agent **nicht**, wenn 1Password als Flatpak oder aus dem Snap Store installiert ist.

Auf Fedora Atomic ist das Flatpak aber der naheliegende Weg. Die native Fassung käme als RPM und müsste ins System gelayert werden. Wer das vermeiden will, nimmt für dieses Gerät einen gewöhnlichen Schlüssel unter `~/.ssh`, mit Passphrase und `ssh-agent`, statt den Schlüssel aus 1Password zu teilen.

Den Schlüssel aus 1Password zu exportieren und auf den Rechner zu kopieren, wäre der schlechteste Ausweg. Dann gibt es dieselbe Datei an mehreren Orten.

An der Dokumentation von 1Password geprüft (2026-12-27), nicht ausprobiert.

## Verbindungen

- [[Jedes Gerät bekommt einen eigenen SSH-Schlüssel]] – der Ausweg, ohne einen Schlüssel zu kopieren
- [[Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc]] – was die native Fassung auf einem Image-System kostet
- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – warum Programme mit Oberfläche hier als Flatpak kommen

## Quellen

- 1Password-Entwicklerdokumentation: [SSH agent](https://www.1password.dev/ssh/agent/), Hinweis im Abschnitt zu Linux
