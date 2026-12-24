---
id: 202612221430
title: In Anführungszeichen ist die Tilde kein Home-Verzeichnis
type: zettel
tags:
  - shell
created: 2026-12-22
---

Die Shell ersetzt `~` durch das Home-Verzeichnis, aber nur, wenn die Tilde **ohne Anführungszeichen** am Anfang steht. In Anführungszeichen ist sie ein gewöhnliches Zeichen, und gesucht wird ein Ordner, der wirklich `~` heißt:

```bash
ls "~/Meine Notizen"     # Datei oder Verzeichnis nicht gefunden
ls ~/"Meine Notizen"     # richtig: Tilde außerhalb
ls "$HOME/Meine Notizen" # richtig: Variablen gelten in doppelten Anführungszeichen
```

Die Falle schnappt meist bei Pfaden mit Leerzeichen zu, weil man sie in Anführungszeichen setzen muss.

## In Nushell ist es uneinheitlich

Dort hängt es vom Befehl ab, ob er die Tilde selbst auflöst (geprüft mit 0.115.1):

| Aufruf | Ergebnis |
|---|---|
| `cd "~/x"` | wechselt ins Home |
| `"~/x" \| path exists` | sieht im Home nach |
| `"~/x" \| path expand` | liefert den vollen Pfad im Home |
| `ls "~/x"` | nicht gefunden |
| `mkdir "~/x"` | legt im aktuellen Ordner einen Ordner namens `~` an |

Sicher ist ein zusammengesetzter Pfad:

```nu
mkdir ($env.HOME | path join "Meine Notizen")
mkdir ("~/Meine Notizen" | path expand)          # gleichwertig
```

> [!warning] Ein Ordner namens ~
> Ist er versehentlich entstanden, löscht `rm -r ~` das **Home-Verzeichnis** und nicht diesen Ordner. Mit `./~` ist der Ordner gemeint. Vorher mit `ls ./~` nachsehen.

## Verbindungen

- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – auch dort entscheidet die Art der Anführungszeichen
- [[Ein Suchmuster ohne Treffer bleibt in Bash als Text stehen]] – eine zweite Ersetzung, die still ausbleiben kann

## Quellen

- Bash-Handbuch: [Tilde Expansion](https://www.gnu.org/software/bash/manual/html_node/Tilde-Expansion.html)
- Eigener Test, 2026-12-22 und 2026-12-24
