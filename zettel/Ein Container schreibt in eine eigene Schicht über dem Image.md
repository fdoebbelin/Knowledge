---
id: 202611291605
title: Ein Container schreibt in eine eigene Schicht über dem Image
type: zettel
tags:
  - container
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Recherche Virtualisierung und Container.md
  - 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Ein **Image** besteht aus übereinandergelegten Schichten, die nur gelesen werden. Beim Bauen erzeugen Anweisungen, die das Dateisystem ändern, etwa `RUN` und `COPY`, neue Schichten. Startet man einen Container, kommt obenauf eine dünne, **beschreibbare Schicht**, die nur ihm gehört.

Ändert der Container eine Datei aus dem Image, wird sie zuerst in seine Schicht kopiert und dort bearbeitet (**Copy-on-Write**). Das Image bleibt unverändert. Deshalb können sich viele Container dieselben Image-Schichten teilen, ohne dass jeder eine eigene Kopie braucht.

## Was mit den Daten geschieht

| Aktion | Schreibschicht |
|---|---|
| Container stoppen und wieder starten | bleibt erhalten |
| Container entfernen | wird gelöscht |

Daten, die den Container überleben sollen, gehören deshalb in ein **Volume**. Das empfiehlt die Dokumentation auch für Daten, in die viel geschrieben wird.

```bash
docker run -v meine-daten:/var/lib/app mein-image
```

## Verbindungen

- [[Die Größen in podman images zählen gemeinsame Schichten mehrfach]] – was geteilte Schichten für den Platzbedarf heißen
- [[docker run legt einen neuen Container an, start und exec nutzen einen vorhandenen]] – warum ein neues `run` mit leerer Schreibschicht beginnt
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – wie der Aufbau von Images festgelegt ist
- [[Git speichert gleichen Inhalt nur einmal]] – ein verwandter Gedanke: Gleiches wird geteilt statt kopiert

## Quellen

- Docker-Dokumentation: [Storage drivers](https://docs.docker.com/engine/storage/drivers/)
