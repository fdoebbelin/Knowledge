---
id: 202611291854
title: Linux-Systemverwaltung
type: struktur
tags:
  - linux
created: 2026-11-29
---

Einzelne Aufgaben rund um ein laufendes Linux-System: eigene Dienste mit systemd, Energie und Notebook. Die Abschnitte sind voneinander unabhängig. Wie der Rechner startet, steht unter [[Booten, UEFI und Rettung]], das image-basierte Fedora unter [[Entwickeln auf Fedora Atomic]].

## Eigene Dienste

- [[Eine systemd-Vorlage dient vielen Instanzen]] – eine Unit-Datei für viele ähnliche Aufgaben
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – die Vorlage in der Anwendung
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – Dienste ohne Sitzung
- [[Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an]] – Verzeichnisse beim Start anlegen lassen

## Energie und Notebook

- [[logind bestimmt, was beim Zuklappen eines Notebooks passiert]] – das Verhalten des Deckels
- [[Für den Ruhezustand reicht zram nicht]] – Voraussetzungen und Grenzen
- [[Den Akkustand liest man direkt aus sysfs]] – Abfrage ohne Zusatzprogramm
