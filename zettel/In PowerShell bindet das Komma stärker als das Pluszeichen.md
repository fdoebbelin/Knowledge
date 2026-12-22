---
id: 202612221211
title: In PowerShell bindet das Komma stärker als das Pluszeichen
type: zettel
tags:
  - windows
  - shell/powershell
created: 2026-12-22
---

In den meisten Sprachen trennt das Komma nur Listenelemente. In PowerShell ist es ein Operator, der eine Liste baut, und er hat **Vorrang vor `+`**. Wer in einer Liste Text zusammensetzt, bekommt deshalb ein Element zu viel:

```powershell
$block = 'NEU '
@('ALT', $block + 'Überschrift').Count      # 3
@('ALT', ($block + 'Überschrift')).Count    # 2
```

Die erste Zeile liest PowerShell als `('ALT', $block) + 'Überschrift'`: Zuerst entsteht eine Liste mit zwei Elementen, dann wird ein drittes angehängt.

Eine Fehlermeldung gibt es nicht. Nimmt ein Skript die Liste als Paar aus altem und neuem Text, bleibt das dritte Element einfach liegen. So verschwanden bei einer automatischen Ersetzung unbemerkt Überschriften aus einem Dokument.

## Abhilfe

- Ausdrücke in Listen **immer klammern**.
- Für Paare lieber **benannte Felder** verwenden. Dort gibt es kein Komma, das stören kann:

```powershell
@{ alt = 'ALT'; neu = $block + 'Überschrift' }
```

Getestet mit PowerShell 7.4.2 unter Linux (2026-12-22).

## Verbindungen

- [[PowerShell behandelt typografische Anführungszeichen wie gerade]] – die zweite Falle beim Bearbeiten deutscher Texte
- [[Ein Skript prüft vor dem Ersetzen die Zahl der Treffer]] – die Prüfung, mit der ein solcher Fehler auffällt
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – auch dort ist ein harmlos wirkendes Zeichen ein Operator
- [[Windows und WSL]] – Strukturzettel zu diesem Thema

## Quellen

- Microsoft Learn: [about_Operator_Precedence](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_operator_precedence)
- Eigener Test, 2026-12-22
