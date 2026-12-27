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
- [[Git findet Inhalte auch in alten Commits]] – nach einem Text suchen, der längst gelöscht ist
- [[Ein neu gesetzter Git-Tag lässt das alte Tag-Objekt zurück]] – verworfene Stände vor dem Weitergeben aufräumen
- [[Ein gepushtes Geheimnis muss man austauschen]] – die Folge für Zugangsdaten
- [[Aider macht jede Änderung zu einem Git-Commit]] – die Historie als Sicherheitsnetz für Agentenarbeit

## Stolpersteine

- [[Aus einem ausgeschlossenen Ordner kann .gitignore nichts wieder freigeben]] – warum eine Ausnahme ohne Meldung wirkungslos bleibt
- [[Zeilenenden legt man mit .gitattributes für alle fest]] – warum Dateien zwischen Windows und Linux vollständig geändert erscheinen
- [[Ein Obsidian-Vault in Git teilt Einstellungen, aber nicht den Fensterzustand]] – ein Vault auf mehreren Rechnern ohne ständige Konflikte
- [[Unter Windows versteckt git init nur den Ordner .git]] – warum `.gitignore` im Explorer sichtbar ist, `.git` aber nicht
- [[Git maskiert Umlaute in Dateinamen]] – die Falle für Skripte, die Dateilisten verarbeiten
- [[Obsidian schreibt seine Einstellungsdateien ohne Zeilenumbruch am Ende]] – warum eine Datei immer wieder als geändert erscheint
- [[Vor einer Migration den Code auf dem Server mit dem Git-Stand vergleichen]] – was live läuft, steht nicht unbedingt im Repository

## Branches und Remotes

- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – ein gemeinsames Repository ohne Hosting-Dienst
- [[Ein Bare-Repository kann Force-Push und Löschen verbieten]] – Branches auf dem eigenen Server schützen
- [[Ein post-receive-Hook hält einen Ordner auf dem Stand eines Branches]] – nach jedem Push die Dateien auf dem Server aktualisieren
- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – kurze Adressen für Server und Remotes
- [[Ein Upstream-Branch erspart bei Push und Pull die Zielangabe]] – die Zuordnung zwischen lokal und Remote
- [[git status fragt das Remote nicht]] – woher die Angabe „vor/zurück“ stammt
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – den Fetch automatisieren
- [[git fetch kann einen Branch aktualisieren, ohne dorthin zu wechseln]] – den lokalen Branch gleich mitziehen
- [[git fetch lässt einen vorhandenen Tag auf dem alten Stand]] – warum man veröffentlichte Tags nicht verschiebt
- [[git push überträgt Tags nicht von selbst]] – warum ein neuer Tag auf dem Server fehlt

## Zusammenführen und Konflikte

- [[Mit pull.ff only spult git pull nur vor]] – holen, ohne nebenbei zu mergen
- [[Git lehnt einen Push ab, wenn dem lokalen Branch Commits des Remotes fehlen]] – die Sperre, die fremde Arbeit schützt
- [[git pull --rebase setzt eigene Commits auf den neuen Stand]] – der Ausweg mit linearer Historie, samt Konflikten
- [[git merge-tree zeigt Konflikte, bevor man zusammenführt]] – die Vorschau, ohne etwas anzufassen
- [[Beim Rebase sind ours und theirs vertauscht]] – im Konflikt die richtige Seite wählen
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – und warum `--force-with-lease` die bessere Wahl ist

## Zusammenarbeit mit anderen

- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – zwei Remotes für einen Klon
- [[Ein eigener Branch trennt die eigene Arbeit vom fremden Stand]] – der einfachere Weg, wenn man nicht pushen darf
- [[Git-Worktrees geben jedem Agenten ein eigenes Arbeitsverzeichnis]] – mehrere Branches gleichzeitig in getrennten Ordnern
- [[Drei Punkte in git diff zeigen nur, was der Branch geändert hat]] – einen Branch richtig mit `main` vergleichen
- [[Ein geprüfter Branch kann sich bis zum Merge noch ändern]] – nur zusammenführen, was man gesehen hat
- [[Ein Git-Workflow legt fest, wie ein Team Änderungen zusammenführt]] – wie sich die Bausteine zu einer Verabredung fügen

## GitHub auf der Kommandozeile

- [[GitHub nimmt für Git-Zugriffe kein Kontopasswort an]] – die zwei Wege der Anmeldung, auch ohne die CLI
- [[gh liefert Git das Token für HTTPS]] – wie Git sich über die GitHub CLI anmeldet
- [[Das Konto in gh ist unabhängig vom Konto im Browser]] – die Ursache, wenn ein Push mit dem falschen Konto scheitert
- [[Bei mehreren GitHub-Konten entscheidet der Kontoname in der Adresse]] – dasselbe mit dem Git Credential Manager
- [[gh repo create bringt ein lokales Repository zu GitHub]] – ein vorhandenes Projekt hochladen
- [[gh repo create legt ein neues Repository an und klont es sofort]] – ein neues Projekt auf GitHub beginnen
- [[Ein öffentliches Repository ohne Lizenz darf man ansehen, aber nicht weiterverwenden]] – warum ein öffentliches Projekt eine Lizenz braucht
- [[gh repo clone richtet bei Forks ein upstream-Remote ein]] – ein Repository auf den Rechner holen
- [[In einem Fork sind GitHub Actions zunächst ausgeschaltet]] – warum im Fork kein Workflow läuft

## Dateien weiterreichen

- [[Ein Austausch-Repository stellt Dateien zu, ohne sie zu bearbeiten]] – die Poststelle als Muster
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – verschieben, ohne etwas zu verlieren
- [[Ein Ziffernpräfix sortiert Namen vor die Buchstaben]] – Namen, die verlässlich sortieren

## Quellen

- [[Anleitung zum Aufbau einer Poststelle für Projektdateien]] – woraus die Zettel zum Speichern und Weiterreichen entstanden sind
- [[Atlassian – Git-Workflows im Vergleich]] – Hintergrund zu Push-Konflikten, Rebase und Workflows
