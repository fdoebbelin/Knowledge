---
id: 202612131312
title: Netzwerk und Freigaben
type: struktur
tags:
  - netzwerk
created: 2026-12-13
---

Wie Rechner einander erreichen und wie man Dateien und Dienste über das Netz freigibt. Der Lesepfad beginnt mit der Schicht, auf der alles aufbaut, und geht dann zu einzelnen Aufgaben.

## Grundbegriffe

- [[Das Internet ist nicht das Web]] – das Netz und die Dienste, die darauf laufen

## Ins Netz kommen

- [[NetworkManager bevorzugt das WLAN mit der höheren Priorität]] – den Hotspot des Handys als Notlösung einrichten

## Dateien freigeben

- [[macOS 27 öffnet keine AFP-Freigaben mehr]] – warum ein NAS vom Mac aus über SMB eingebunden wird
- [[virtiofs reicht ein Host-Verzeichnis ohne Netzwerk in die VM]] – die Alternative, wenn die Gegenseite eine VM auf demselben Rechner ist

## Andere Rechner erreichen

- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – Adresse, Benutzer und Schlüssel einmal festlegen
- [[Jedes Gerät bekommt einen eigenen SSH-Schlüssel]] – Schlüssel nicht kopieren, sondern je Gerät erzeugen
- [[Der SSH-Agent von 1Password fehlt in der Flatpak-Fassung]] – eine Grenze auf Fedora Atomic
- [[Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze]] – damit ein wartendes Programm die Sitzung nicht blockiert
- [[Die SSH-Warnung „server gave bad signature for RSA key“ ist harmlos]] – woher die Meldung nach dem Login kommt und wie man sie abschaltet

## Dienste erreichbar machen

- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – und warum er dann oft auch im ganzen Netz steht
- [[Rootless-Container öffnen standardmäßig keine Ports unter 1024]] – die Grenze für normale Benutzer
