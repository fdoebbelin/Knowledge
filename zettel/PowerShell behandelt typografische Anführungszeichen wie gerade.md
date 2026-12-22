---
id: 202612221212
title: PowerShell behandelt typografische Anführungszeichen wie gerade
type: zettel
tags:
  - windows
  - shell/powershell
created: 2026-12-22
---

Für die meisten Programmiersprachen sind „ und “ gewöhnliche Zeichen. PowerShell nimmt sie als Anführungszeichen, genau wie `"`. Das hilft, wenn eine Textverarbeitung kopierten Code „verschönert“ hat, stört aber bei deutschen Texten in einem Skript:

```powershell
$x = "Er sagte „Hallo“ laut"    # Fehler: Unerwartetes Token
$x = 'Er sagte „Hallo“ laut'    # richtig
```

In der ersten Zeile beendet schon das „ den Text. Der Rest ist für PowerShell Code und ergibt keinen Sinn.

Dasselbe gilt für die einfachen Zeichen: Der typografische Apostroph ’ beendet einen Text in `'…'`.

```powershell
$x = 'Das ist Annas’ Buch'      # Fehler
```

## Abhilfe

- Texte mit „…“ in **einfache** gerade Anführungszeichen setzen.
- Kommt beides vor, das störende Zeichen verdoppeln oder den Text aus einer Datei lesen, statt ihn ins Skript zu schreiben.

Getestet mit dem Parser von PowerShell 7.4.2 (2026-12-22), außer dem Verdoppeln.

## Verbindungen

- [[In PowerShell bindet das Komma stärker als das Pluszeichen]] – ein weiterer Stolperstein, der aber keine Fehlermeldung auslöst
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – in Nushell sind es die Klammern, die im Text stören
- [[Windows und WSL]] – Strukturzettel zu diesem Thema

## Quellen

- Microsoft Learn: [about_Quoting_Rules](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_quoting_rules)
- Eigener Test, 2026-12-22
