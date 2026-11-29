---
id: 202611281424
title: Git und Dateiablage
type: struktur
tags:
  - git
  - dateiablage
created: 2026-11-28
---

Was Git mit den Dateien macht, die man ihm anvertraut, und wie man Dateien geordnet zwischen Projekten weiterreicht. Erst das Speichern verstehen, dann die Ablage darauf aufbauen. Dazu kommen die Zusammenarbeit über Branches und Remotes und die Arbeit mit GitHub auf der Kommandozeile.

## Wie Git speichert

- [[Git speichert gleichen Inhalt nur einmal]] – die Prüfsumme als Adresse eines Inhalts
- [[Binärdateien lassen ein Git-Repository schnell wachsen]] – PDFs und Bilder, Größengrenzen, Auswege
- [[Eine gelöschte Datei bleibt in der Git-Historie]] – zurückholen, und warum Löschen keinen Platz schafft
- [[Ein gepushtes Geheimnis muss man austauschen]] – die Folge für Zugangsdaten
- [[Aider macht jede Änderung zu einem Git-Commit]] – die Historie als Sicherheitsnetz für Agentenarbeit

## Branches und Remotes

- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – ein gemeinsames Repository ohne Hosting-Dienst
- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – kurze Adressen für Server und Remotes
- [[Ein Upstream-Branch erspart bei Push und Pull die Zielangabe]] – die Zuordnung zwischen lokal und Remote
- [[git status fragt das Remote nicht]] – woher die Angabe „vor/zurück“ stammt
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – den Fetch automatisieren
- [[Mit pull.ff only spult git pull nur vor]] – holen, ohne nebenbei zu mergen
- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]] – die Sperre, die fremde Arbeit schützt
- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – der Ausweg mit linearer Historie, samt Konflikten
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – und warum `--force-with-lease` die bessere Wahl ist
- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – zwei Remotes für einen Klon
- [[Ein Git-Workflow legt fest, wie ein Team Änderungen zusammenführt]] – wie sich die Bausteine zu einer Verabredung fügen

## GitHub auf der Kommandozeile


- [[GitHub nimmt für Git-Zugriffe kein Kontopasswort an]] – die zwei Wege der Anmeldung, auch ohne die CLI
- [[gh liefert Git das Token für HTTPS]] – wie Git sich über die GitHub CLI anmeldet
- [[Das Konto in gh ist unabhängig vom Konto im Browser]] – die Ursache, wenn ein Push mit dem falschen Konto scheitert
- [[gh repo create bringt ein lokales Repository zu GitHub]] – ein vorhandenes Projekt hochladen
- [[gh repo create legt ein neues Repository an und klont es sofort]] – ein neues Projekt auf GitHub beginnen
- [[gh repo clone richtet bei Forks ein upstream-Remote ein]] – ein Repository auf den Rechner holen

## Dateien weiterreichen

- [[Ein Austausch-Repository stellt Dateien zu, ohne sie zu bearbeiten]] – die Poststelle als Muster
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – verschieben, ohne etwas zu verlieren
- [[Ein Ziffernpräfix sortiert Namen vor die Buchstaben]] – Namen, die verlässlich sortieren

## Quellen

- [[Anleitung zum Aufbau einer Poststelle für Projektdateien]] – woraus die Zettel zum Speichern und Weiterreichen entstanden sind
- [[Atlassian – Git-Workflows im Vergleich]] – Hintergrund zu Push-Konflikten, Rebase und Workflows
