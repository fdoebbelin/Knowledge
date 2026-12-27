---
id: 202612270733
title: In Nushell startet job spawn ein Programm im Hintergrund, nicht das Und-Zeichen
type: zettel
tags:
  - shell/nushell
created: 2026-12-27
---

In Bash startet `foot &` ein Programm im Hintergrund. Nushell kennt dieses Zeichen nicht als Operator, sondern reicht es als gewöhnliches Argument weiter:

```nu
^echo a &      # gibt aus: a &
```

Das Terminal foot versucht dann, ein Programm namens `&` zu starten, und meldet `&: failed to execute: No such file or directory`.

Die Entsprechung in Nushell:

```nu
job spawn { foot }
job list
job kill 1
```

## Der Unterschied zu Bash

Ein Job ist hier ein Thread der Shell. **Endet die Shell, endet auch das Programm.** Ein `disown` gibt es nicht. Soll ein Programm die Shell überleben, startet es jemand anderes:

```nu
setsid -f foot             # in einer eigenen Sitzung
swaymsg exec foot          # Sway startet das Programm
```

In einer interaktiven Sitzung warnt das erste `exit`, solange noch Jobs laufen; erst ein zweites beendet Shell und Jobs.

Geprüft mit Nushell 0.116.0 und Sway 1.12: Ein Prozess aus `job spawn` war nach dem Ende der Shell weg, die Prozesse aus `setsid -f` und `swaymsg exec` liefen weiter. Die Warnung bei `exit` folgt der Dokumentation.

## Verbindungen

- [[Nushell-Befehle verdecken gleichnamige Programme]] – wozu das `^` vor `echo` dient
- [[Eine Prozessgruppe beendet man mit einem einzigen kill]] – mehrere Hintergrundprozesse zusammen beenden
- [[Ein Terminal-Multiplexer lässt Programme weiterlaufen, wenn das Fenster zugeht]] – der Weg für Programme, zu denen man zurückkehren will

## Quellen

- Nushell-Buch: [Background Jobs](https://www.nushell.sh/book/background_jobs.html)
- Eigener Test, 2026-12-27
