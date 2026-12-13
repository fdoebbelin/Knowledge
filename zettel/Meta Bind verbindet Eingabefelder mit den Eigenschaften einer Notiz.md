---
id: 202612131241
title: Meta Bind verbindet Eingabefelder mit den Eigenschaften einer Notiz
type: zettel
tags:
  - wissensmanagement
created: 2026-12-13
---

Eigenschaften einer Obsidian-Notiz stehen im Frontmatter. Um einen Wert zu ändern, muss man dorthin. Die Erweiterung **Meta Bind** setzt Eingabefelder mitten in den Text, die denselben Wert lesen und schreiben:

```markdown
Teemenge: `INPUT[number:teemenge_g]` g
```

Das Muster ist `INPUT[feldtyp(argumente):eigenschaft]`. Im Text steht das Feld in Backticks, allein stehend auch als Codeblock mit der Sprache `meta-bind`.

```text
INPUT[slider(minValue(60), maxValue(100), addLabels):temperatur]
INPUT[toggle:erledigt]
```

Weitere Feldtypen sind unter anderem Text, Datum, Uhrzeit, Auswahl und Liste.

## Rechnen mit den Werten

Ein `VIEW`-Feld zeigt ein Ergebnis, das sich mit den Eingaben ändert. Eigenschaften stehen darin in geschweiften Klammern:

```text
VIEW[{ziehzeit_s} / 60][math]
```

## Werte aus einer anderen Notiz

```text
INPUT[toggle:Notizname#erledigt]
```

In den Beispielen der Dokumentation steht der Name ohne `.md`. Gibt es ihn mehrfach, schreibt man den Pfad ab dem Wurzelordner des Vaults davor.

## Was man wissen sollte

- Die Felder erscheinen in der Live-Vorschau und in der Leseansicht.
- Der Wert liegt weiter im Frontmatter. Ohne die Erweiterung bleibt die Notiz lesbar, nur steht statt des Feldes der Code da. Andere Erweiterungen wie Dataview können denselben Wert auswerten.
- Die zusätzliche Erweiterung JS Engine braucht man nur für Ansichten mit eigenem JavaScript.

Zahlenfelder sind in einem Vault im Einsatz. Schieberegler, `VIEW` und der Bezug auf eine andere Notiz sind nur der Dokumentation entnommen.

## Verbindungen

- [[Ein Agentengedächtnis aus Markdown-Dateien wird durch einen Suchindex nutzbar]] – auch dort bleibt Markdown die Quelle, Werkzeuge kommen obendrauf

## Quellen

- Dokumentation von Meta Bind: [Input Fields](https://www.moritzjung.dev/obsidian-meta-bind-plugin-docs/guides/inputfields/), [Bind Targets](https://www.moritzjung.dev/obsidian-meta-bind-plugin-docs/guides/bindtargets/), [View Fields](https://www.moritzjung.dev/obsidian-meta-bind-plugin-docs/guides/viewfields/)
