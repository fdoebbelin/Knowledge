---
id: 202612132141
title: Nushell führt die Skripte aus profile.d nicht aus
type: zettel
tags:
  - shell/nushell
created: 2026-12-13
---

Unter `/etc/profile.d/` legen Pakete kleine Skripte ab, die beim Start einer Shell Variablen setzen. Geschrieben sind sie für Bash und verwandte Shells. Nushell hat eine andere Syntax und führt sie nicht aus, auch nicht mit `--login`.

Meist fällt das nicht auf: Startet man Nushell aus Bash heraus oder aus einer Sitzung, die über eine Login-Shell begonnen hat, sind die Variablen schon gesetzt und werden vererbt. Startet dagegen das Terminalprogramm Nushell direkt, fehlt alles, was erst **pro Terminal** entsteht.

Ein Beispiel ist `GPG_TTY`. Fedora setzt die Variable in `/etc/profile.d/gnupg2.sh`, damit GnuPG weiß, in welchem Terminal es nach der Passphrase fragen soll:

| Shell im selben Terminal | `GPG_TTY` |
|---|---|
| `bash --login -i` | `/dev/pts/2` |
| `nu --login` | nicht gesetzt |

## Praktisch

Was man braucht, überträgt man in die eigene Konfiguration, etwa in `env.nu`:

```nu
$env.GPG_TTY = (^tty | str trim)
```

Das Zeichen `^` ruft ausdrücklich das externe Programm auf.

Welche Skripte überhaupt infrage kommen, zeigt ein Blick in `/etc/profile.d/`. Die meisten betreffen nur Bash, etwa die Eingabeaufforderung oder die Vervollständigung.

Getestet mit Nushell 0.116 auf Fedora Sway Atomic 44.

## Verbindungen

- [[Nushell-Befehle verdecken gleichnamige Programme]] – wann das `^` nötig ist
- [[In Nushell ist PATH eine Liste]] – eine Variable, die man ebenfalls in der eigenen Konfiguration ergänzt

## Quellen

- Eigener Test, 2026-12-13
