---
id: 202612130947
title: Git maskiert Umlaute in Dateinamen
type: zettel
tags:
  - git
created: 2026-12-13
---

Befehle wie `git ls-files`, `git status` und `git diff --name-only` geben Dateinamen mit Umlauten in der Voreinstellung verändert aus. Aus `Pläne.md` wird:

```text
"Pl\303\244ne.md"
```

Git setzt den Namen in Anführungszeichen und schreibt jedes Byte außerhalb von ASCII als Oktalzahl. Am Repository ist nichts falsch, nur die Ausgabe ist maskiert. Ein Skript, das diese Namen weiterverwendet, findet die Dateien aber nicht.

Für lesbare Ausgabe schaltet man die Maskierung ab, einmalig oder dauerhaft:

```bash
git -c core.quotepath=false ls-files
git config --global core.quotepath false
```

## In Skripten

Verlässlicher ist `-z`. Damit gibt Git die Namen unverändert aus und trennt sie durch ein Nullzeichen, das in keinem Dateinamen vorkommen kann. So stören auch Leerzeichen und Anführungszeichen nicht:

```powershell
$dateien = (git ls-files -z) -split "`0" | Where-Object { $_ }
```

Ein Anzeichen für das Problem: Das Skript meldet genau die Dateien mit Umlauten als fehlend, alle anderen nicht.

Geprüft mit Git 2.56 unter Windows und PowerShell 7.

## Verbindungen

- [[Nushell-Befehle verdecken gleichnamige Programme]] – ein weiterer Stolperstein, wenn Skripte Ausgaben anderer Programme verarbeiten
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – beim Vergleich von Dateien fällt der Fehler typischerweise auf

## Quellen

- Git-Dokumentation: [core.quotePath](https://git-scm.com/docs/git-config#Documentation/git-config.txt-corequotePath)
