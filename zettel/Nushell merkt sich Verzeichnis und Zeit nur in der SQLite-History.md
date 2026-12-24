---
id: 202612241603
title: Nushell merkt sich Verzeichnis und Zeit nur in der SQLite-History
type: zettel
tags:
  - shell/nushell
created: 2026-12-24
---

Wer später wissen will, **wo** und **wann** ein Befehl lief, braucht in Nushell das richtige Format für die Befehlshistorie. Voreingestellt ist `plaintext`, eine Textdatei mit einem Befehl je Zeile. Mehr weiß sie nicht.

Mit `sqlite` speichert Nushell zu jedem Befehl auch das Verzeichnis, die Startzeit, die Dauer und den Exit-Code:

```nu
# config.nu
$env.config.history.file_format = "sqlite"
```

Die Einstellung wird nur beim Start gelesen, danach also Nushell neu öffnen. Rückwirkend entstehen die Angaben nicht.

| Format | Spalten von `history` |
|---|---|
| `plaintext` | `command`, `index` |
| `sqlite` | `start_timestamp`, `command`, `cwd`, `duration`, `exit_status` |

## Wozu das gut ist

Ein gefundener Befehl wie `podman build -t <image> .` sagt nicht, welcher Ordner mit dem Punkt gemeint war. Mit SQLite lässt sich das nachsehen:

```nu
history | where command =~ 'podman build' | select start_timestamp cwd command exit_status
```

Mit `plaintext` bricht diese Abfrage ab, sobald es Treffer gibt, weil es die Spalten nicht gibt.

Getestet mit Nushell 0.115.1, beide Formate in eigenen Testdateien.

## Verbindungen

- [[podman history zeigt, mit welchen Anweisungen ein Image gebaut wurde]] – das Image liefert die Anweisungen, die History den Ort des Builds
- [[Nushell-Hooks reagieren auf Verzeichniswechsel und Prompt]] – auch dort merkt sich Nushell, was in der Shell geschieht

## Quellen

- `config nu --doc` in Nushell 0.115.1
- Eigener Test, 2026-12-24
