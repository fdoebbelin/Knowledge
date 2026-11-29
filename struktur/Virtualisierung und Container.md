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

## Woraus Container bestehen

- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – die Kernelfunktionen hinter der Abschottung
- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – Schichten, Copy-on-Write und wohin dauerhafte Daten gehören
- [[Die OCI-Standards machen Images zwischen Werkzeugen austauschbar]] – die gemeinsamen Formate

## Mit Docker arbeiten

- [[docker run legt einen neuen Container an, start und exec nutzen einen vorhandenen]] – drei Befehle, die man leicht verwechselt
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – samt der Frage, für wen er erreichbar ist
- [[docker compose up --build baut die Images mit Cache neu]] – Bauen, Cache und neu erzeugte Container

## Rechte und Isolation

- [[Wer den Docker-Daemon steuern darf, hat praktisch Root-Rechte]] – was die Gruppe `docker` wirklich gibt
- [[Podman kommt ohne zentralen Daemon aus]] – der andere Aufbau
- [[In Rootless-Containern entspricht root auf dem Host einem normalen Benutzer]] – wie die Abbildung der Benutzer-IDs wirkt
- [[gVisor und Kata isolieren Container stärker als Namespaces allein]] – wenn der geteilte Kernel nicht reicht
- [[Toolbx ist keine Sandbox]] – ein Container, der nicht zum Absichern gedacht ist

## Das System als Image

- [[bootc aktualisiert das Betriebssystem als Container-Image]] – Container-Technik für das Betriebssystem selbst
- [[Entwickeln auf Fedora Atomic]] – wie man auf einem image-basierten System arbeitet
