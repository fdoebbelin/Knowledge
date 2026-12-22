---
id: 202612221431
title: Ein Suchmuster ohne Treffer bleibt in Bash als Text stehen
type: zettel
tags:
  - shell
created: 2026-12-22
---

Bash ersetzt ein Muster wie `*/.git` durch die passenden Pfade. Gibt es **keinen** Treffer, bleibt das Muster unverändert stehen. Eine Schleife läuft dann nicht null Mal, sondern einmal, mit dem Muster selbst als Wert:

```bash
for d in ~/src/*/.git; do git -C "$(dirname "$d")" fetch; done
# cannot change to '/home/anna/src/*': Datei oder Verzeichnis nicht gefunden
```

Ein Sternchen in einer Fehlermeldung ist deshalb ein deutlicher Hinweis: Das Muster hat nichts gefunden, meist weil der Pfad nicht stimmt.

## Abhilfe

```bash
shopt -s nullglob                  # Muster ohne Treffer verschwinden
for d in ~/src/*/.git; do …; done  # läuft jetzt null Mal
```

`nullglob` gilt für die ganze Shell und kann bei anderen Befehlen überraschen: `ls *.txt` wird ohne Treffer zu `ls` und zeigt alles. In einem Skript schaltet man es darum nur für die Schleife ein, danach mit `shopt -u nullglob` wieder aus. Mit `failglob` bricht Bash stattdessen mit einer Fehlermeldung ab.

In Nushell gibt es das Problem nicht: `glob` liefert ohne Treffer eine leere Liste, `ls` einen Fehler.

## Verbindungen

- [[In Anführungszeichen ist die Tilde kein Home-Verzeichnis]] – auch dort arbeitet ein Befehl mit unersetztem Text
- [[Ein Skript prüft vor dem Ersetzen die Zahl der Treffer]] – dieselbe Vorsicht beim Suchen und Ersetzen

## Quellen

- Bash-Handbuch: [Filename Expansion](https://www.gnu.org/software/bash/manual/html_node/Filename-Expansion.html)
- Eigener Test, 2026-12-22
