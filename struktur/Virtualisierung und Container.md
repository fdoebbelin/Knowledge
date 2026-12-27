---
id: 202611291615
title: Virtualisierung und Container
type: struktur
tags:
  - container
  - virtualisierung
created: 2026-11-29
---

Wie sich virtuelle Maschinen und Container unterscheiden, woraus Container bestehen und welche Rechte beim Betrieb im Spiel sind. Zuerst die Grenze zwischen VM und Container verstehen, darauf bauen die übrigen Abschnitte auf.

## VM und Container

- [[Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit]] – der Unterschied, aus dem fast alles folgt
- [[Hypervisoren vom Typ 1 und 2 unterscheiden sich darin, worauf sie laufen]] – die Grundlage der VMs, mit KVM als Grenzfall
- [[Virtuelle Maschinen mit KVM]] – eigener Lesepfad für den Betrieb von VMs unter Linux

## Woraus Container bestehen

- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – die Kernelfunktionen hinter der Abschottung
- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – Schichten, Copy-on-Write und wohin dauerhafte Daten gehören
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – die gemeinsamen Formate

## Mit Docker arbeiten

- [[docker run legt einen neuen Container an, start und exec nutzen einen vorhandenen]] – drei Befehle, die man leicht verwechselt
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – samt der Frage, für wen er erreichbar ist
- [[docker compose up --build baut die Images mit Cache neu]] – Bauen, Cache und neu erzeugte Container

## Mit Podman arbeiten

Die Beispiele sind mit Blick auf Fedora Atomic geschrieben, die Zettel gelten aber überwiegend auch anderswo. Bei Fedora Silverblue und CoreOS ist Podman laut [podman.io](https://podman.io/docs/installation) schon dabei. Auf anderen Varianten, etwa Sway Atomic, zeigt `podman --version`, ob das auch dort gilt.

- [[Ein vollständiger Image-Name legt die Registry fest]] – woher ein Image wirklich kommt
- [[Bind-Mounts zeigen ein Host-Verzeichnis, benannte Volumes verwaltet Podman]] – wo dauerhafte Daten liegen
- [[Die Volume-Option Z gibt einem Bind-Mount ein eigenes SELinux-Label]] – wenn SELinux den Zugriff verweigert
- [[In einem eigenen Netzwerk erreichen sich Container über ihren Namen]] – mehrere Container verbinden
- [[Ein Pod gibt mehreren Containern ein gemeinsames Netzwerk]] – die engere Kopplung über `localhost`
- [[Rootless-Container öffnen standardmäßig keine Ports unter 1024]] – eine Grenze ohne root
- [[Multi-Stage-Builds lassen Bauwerkzeuge aus dem fertigen Image heraus]] – schlanke eigene Images
- [[podman build holt ein neueres Basis-Image nur mit --pull]] – warum ein Neubau still auf altem Stand bleibt
- [[Compose-Dateien laufen auch mit Podman]] – nur für vorhandene Compose-Dateien; für Dauerbetrieb ist Quadlet der Standard (nächster Abschnitt)

### Images untersuchen und aufräumen

- [[podman history zeigt, mit welchen Anweisungen ein Image gebaut wurde]] – herausfinden, wie ein vorhandenes Image entstanden ist
- [[Layer-Digests im Manifest und diffIDs lassen sich nicht vergleichen]] – die richtigen Prüfsummen vergleichen
- [[Die Größen in podman images zählen gemeinsame Schichten mehrfach]] – warum Löschen oft weniger Platz bringt als erwartet

## Container als Dienste

- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – dauerhaft laufende Container
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – Dienste ab dem Booten
- [[podman auto-update erneuert dafür gekennzeichnete Container]] – neue Images mit Rückfall

## Rechte und Isolation

- [[Wer den Docker-Daemon steuern darf, hat praktisch Root-Rechte]] – was die Gruppe `docker` wirklich gibt
- [[Podman kommt ohne zentralen Daemon aus]] – der andere Aufbau
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – wie die Abbildung der Benutzer-IDs wirkt
- [[gVisor und Kata isolieren Container stärker als Namespaces allein]] – wenn der geteilte Kernel nicht reicht
- [[Toolbx ist keine Sandbox]] – ein Container, der nicht zum Absichern gedacht ist

## Das System als Image

- [[bootc aktualisiert das Betriebssystem als Container-Image]] – Container-Technik für das Betriebssystem selbst
- [[bootc status zeigt, ob ein System schon einem Container-Image folgt]] – ein aus der ISO installiertes System erkennen
- [[Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc]] – warum lokale Pakete und bootc sich nicht vertragen
- [[Ein neuer Benutzer im Image fehlt auf Rechnern mit geänderter passwd]] – eine Falle beim Bau eigener Systemabbilder
- [[Flatpaks kommen nicht ins bootc-Image, sondern werden beim Start nachinstalliert]] – Programme mit Oberfläche für alle Rechner
- [[Ein eigenes Image prüft man in Stufen, vom Container bis zur Testmaschine]] – vom Bau bis zum Ausrollen
- [[Entwickeln auf Fedora Atomic]] – wie man auf einem image-basierten System arbeitet
