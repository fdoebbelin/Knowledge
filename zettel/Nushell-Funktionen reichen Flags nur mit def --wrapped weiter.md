---
id: 202612241523
title: Nushell-Funktionen reichen Flags nur mit def --wrapped weiter
type: zettel
tags:
  - shell/nushell
created: 2026-12-24
---

Eine eigene Nushell-Funktion, die ein externes Programm aufruft, soll oft dessen Flags weiterreichen. Mit einem gewöhnlichen `def` geht das nicht: Nushell hält `-c` für ein Flag der **eigenen** Funktion und bricht ab.

```nushell
def exe [...rest] { ^qemu-img ...$rest }
exe convert -c a.qcow2 b.qcow2
# Error: The `exe` command doesn't have flag `-c`.
```

`def --wrapped` schaltet das ab. Unbekannte Flags landen dann unverändert in der Restliste:

```nushell
def --wrapped exe [...rest] { ^qemu-img ...$rest }
```

Der Preis: Nushell kann Tippfehler in Flags nicht mehr melden, das muss das aufgerufene Programm tun.

## Nebenbei: nicht jeder Name ist frei

Eine solche Hilfsfunktion `run` zu nennen, scheitert mit `Can't use parser keyword`. `run` ist in Nushell 0.115 ein reserviertes Schlüsselwort.

Getestet mit Nushell 0.115.1 (2026-12-24).

## Verbindungen

- [[Nushell-Befehle verdecken gleichnamige Programme]] – wozu das `^` vor dem Programmnamen dient
- [[complete liefert in Nushell auch bei Fehlern Ausgabe und Exit-Code]] – was so eine Hilfsfunktion meist noch braucht

## Quellen

- Nushell-Dokumentation: [def](https://www.nushell.sh/commands/docs/def.html)
- Eigener Test, 2026-12-24
