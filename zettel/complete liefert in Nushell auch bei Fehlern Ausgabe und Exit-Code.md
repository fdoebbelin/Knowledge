---
id: 202612221213
title: complete liefert in Nushell auch bei Fehlern Ausgabe und Exit-Code
type: zettel
tags:
  - shell/nushell
created: 2026-12-22
---

In Bash fängt man mit `2>&1` auch die Fehlermeldungen eines Programms auf und prüft danach den Exit-Code. Die naheliegende Übersetzung nach Nushell ist `o+e>|`. Sie leitet zwar beide Ausgaben weiter, aber ein Exit-Code ungleich 0 bricht das Skript ab:

```nu
^ls /gibtsnicht o+e>| lines | print
print "weiter"      # wird nicht mehr erreicht
# External command had a non-zero exit code
```

Wer mit einem Fehlschlag rechnet und ihn selbst auswerten will, nimmt `complete`. Der Befehl wartet auf das Ende des Programms und liefert einen Datensatz mit `stdout`, `stderr` und `exit_code`:

```nu
let ergebnis = (^ls /gibtsnicht | complete)
if $ergebnis.exit_code != 0 {
    print $"Fehler: ($ergebnis.stderr | str trim)"
}
print "weiter"      # läuft
```

Weil `complete` alles sammelt, erscheint die Ausgabe erst am Schluss. Für lang laufende Programme, denen man zusehen will, eignet es sich nicht. Soll das Skript bei einem Fehler nur nicht abbrechen, genügt `try { … } catch { … }`.

Getestet mit Nushell 0.115.1 (2026-12-22).

## Verbindungen

- [[Eine Closure ist in Nushell kein Text für externe Programme]] – der umgekehrte Weg: einem Programm Daten übergeben
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – in Bash muss man das Abbrechen erst einschalten
- [[Nushell]] – Strukturzettel zu diesem Thema

## Quellen

- Nushell-Dokumentation: [complete](https://www.nushell.sh/commands/docs/complete.html)
- Eigener Test, 2026-12-22
