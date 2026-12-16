---
id: 202612161100
title: clap zeigt die Usage-Zeile nicht bei jedem Bedienfehler
type: zettel
tags:
  - rust
created: 2026-12-16
---

`clap` ist die verbreitetste Bibliothek für Kommandozeilen in Rust. Wer Tests für die Fehlermeldungen eines Werkzeugs schreibt, nimmt leicht an, dass jede Fehlermeldung eine `Usage:`-Zeile enthält. Das stimmt nicht:

| Bedienfehler | Ausgabe auf stderr | `Usage:`-Zeile |
|---|---|---|
| Argument fehlt | `the following required arguments were not provided` | ja |
| unbekannter Unterbefehl | `unrecognized subcommand '…'` | ja |
| ungültiger Wert | `invalid value 'one' for '<DIVIDEND>': invalid float literal` | **nein** |

Gleich ist in allen drei Fällen nur zweierlei:

- der **Exit-Code 2**,
- die Schlusszeile `For more information, try '--help'.`

Ein robuster Test prüft deshalb diese beiden und nicht die `Usage:`-Zeile.

## Weitere Eigenheiten

- In Hilfe und Fehlermeldungen stehen Argumente in Großbuchstaben und spitzen Klammern: Das Feld `divisor` erscheint als `<DIVISOR>`.
- `--help` schreibt auf **stdout** und endet mit Exit-Code 0; das ist kein Fehler.
- Eine negative Zahl wie `-6` hält clap für eine Option. Bei Zahlenargumenten braucht es deshalb `#[arg(allow_negative_numbers = true)]`.

Getestet mit clap 4.6 und `derive` an einem Werkzeug mit dem Unterbefehl `divide`. Das Verhalten ohne `allow_negative_numbers` stammt aus der Dokumentation und ist nicht getestet.

## Verbindungen

- [[Auf einem deutschen System findet grep die englischen Feldnamen nicht]] – dieselbe Lehre von der anderen Seite: Wer Ausgaben auswertet, verlässt sich besser auf feste Merkmale als auf den genauen Wortlaut

## Quellen

- clap-Dokumentation: [Arg::allow_negative_numbers](https://docs.rs/clap/latest/clap/struct.Arg.html#method.allow_negative_numbers)
- Eigener Test, 2026-12-16
