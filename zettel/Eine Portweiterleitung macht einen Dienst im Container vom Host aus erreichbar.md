---
id: 202611291609
title: Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar
type: zettel
tags:
  - container/docker
  - sicherheit
created: 2026-11-29
herkunft:
  - 02-Tech/Virtualization/00 Einrichtung einer Container-Umgebung.md
  - 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Ein Dienst in einem Container lauscht in dessen eigenem Netzwerk. Damit man ihn über den Host erreicht, **veröffentlicht** man beim Start einen Port. Die Angabe lautet `-p HOSTPORT:CONTAINERPORT`:

```bash
docker run -d -p 8080:80 --name webserver nginx
```

Der Webserver lauscht im Container auf Port 80. Auf dem Host ist er unter `http://localhost:8080` erreichbar. `-d` lässt den Container im Hintergrund laufen.

Die Anweisung `EXPOSE` in einem Dockerfile veröffentlicht dagegen **nichts**. Sie hält nur fest, auf welchem Port der Dienst im Container lauscht. Beim Start braucht es trotzdem `-p`, oder `-P`, das die so genannten Ports auf Ports des Hosts legt.

## Nicht nur für den eigenen Rechner

Ohne weitere Angabe veröffentlicht Docker den Port auf **allen Adressen** des Hosts. Der Dienst ist dann auch von anderen Rechnern aus erreichbar, soweit das Netz sie durchlässt. Soll nur der eigene Rechner zugreifen, gehört die Loopback-Adresse dazu:

```bash
docker run -d -p 127.0.0.1:8080:80 --name webserver nginx
```

Laut Docker-Dokumentation konnten vor Version 28.0.0 Rechner im selben Netzsegment auch solche an localhost gebundenen Ports erreichen. Eine ältere Docker-Version ist also ein Grund, genauer hinzusehen.

## Verbindungen

- [[docker run legt einen neuen Container an, start und exec nutzen einen vorhandenen]] – der Befehl, zu dem die Angabe gehört
- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – der Netzwerk-Namespace als Grund für die Weiterleitung
- [[Ein offenes Kontrollpanel eines Agenten gibt seine Zugangsdaten preis]] – was ein ungewollt erreichbarer Dienst anrichten kann

## Quellen

- Docker-Dokumentation: [Port publishing and mapping](https://docs.docker.com/engine/network/port-publishing/)
- Docker-Dokumentation: [Dockerfile reference, EXPOSE](https://docs.docker.com/reference/dockerfile/)
