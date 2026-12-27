---
id: 202611291854
title: Linux-Systemverwaltung
type: struktur
tags:
  - linux
created: 2026-11-29
---

Einzelne Aufgaben rund um ein laufendes Linux-System: Dienste mit systemd, Dateien und Programme, Energie und Notebook, Zugang und Sicherheit. Die Abschnitte sind voneinander unabhängig. Wie der Rechner startet, steht unter [[Booten, UEFI und Rettung]], das image-basierte Fedora unter [[Entwickeln auf Fedora Atomic]].

## Eigene Dienste

- [[Eine systemd-Vorlage dient vielen Instanzen]] – eine Unit-Datei für viele ähnliche Aufgaben
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – die Vorlage in der Anwendung
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – Dienste ohne Sitzung
- [[Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an]] – Verzeichnisse beim Start anlegen lassen
- [[Nur ein Display-Manager kann aktiviert sein]] – den Anmeldebildschirm wechseln
- [[Der Anmeldebildschirm kennt die Einstellungen der Sitzung nicht]] – Tastatur, Monitore und Mauszeiger vor der Anmeldung
- [[Der Display-Manager bestimmt mit, welchen PATH die Sitzung bekommt]] – warum nach dem Wechsel Programme fehlen können
- [[loginctl zeigt, auf welcher Konsole die grafische Sitzung läuft]] – von einer Textkonsole sicher zurück in die Sitzung

## Dateien und Programme

- [[Eine Prozessgruppe beendet man mit einem einzigen kill]] – ein Programm samt allem beenden, was es gestartet hat
- [[xdg-mime legt das Standardprogramm je Dateityp fest]] – bestimmen, womit sich eine Datei öffnet
- [[Editoren ersetzen eine Datei beim Speichern oder überschreiben sie]] – warum manche Programme eine Änderung nicht bemerken
- [[Datei nicht gefunden bei einem vorhandenen Programm meint oft den fehlenden Lader]] – was hinter einer irreführenden Fehlermeldung beim Programmstart steckt
- [[Eine gültige Konfiguration kann trotzdem falsche Werte enthalten]] – was ein eingebauter Prüfbefehl aussagt und was nicht
- [[findmnt findet ein Dateisystem über seine UUID, auch wenn die UUID-Spalte leer bleibt]] – eine externe Platte im Skript zuverlässig erkennen
- [[cp -a mit Punkt am Ende überträgt auch die Rechte des Quellordners]] – wie ein geschützter Zielordner beim Kopieren wieder aufgeht

## Energie und Notebook

- [[logind bestimmt, was beim Zuklappen eines Notebooks passiert]] – das Verhalten des Deckels
- [[Für den Ruhezustand reicht zram nicht]] – Voraussetzungen und Grenzen
- [[Den Akkustand liest man direkt aus sysfs]] – Abfrage ohne Zusatzprogramm
- [[Das Rechnermodell steht ohne Root-Rechte in sysfs]] – die genaue Bezeichnung für Treiber und Handbuch
- [[Ein sauberes Journal beweist nicht, dass der Rechner aus war]] – prüfen, ob das Ausschalten geklappt hat

## Zugang und Sicherheit

- [[Ein vergessenes Fedora-Passwort setzt man aus einem Live-System zurück]] – wieder hineinkommen, wenn das Passwort fehlt
- [[Wer an die Platte kommt, umgeht das Anmeldepasswort]] – was ein Anmeldepasswort schützt und was nicht
