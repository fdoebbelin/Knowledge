---
id: 202612130946
title: Aus einem ausgeschlossenen Ordner kann .gitignore nichts wieder freigeben
type: zettel
tags:
  - git
created: 2026-12-13
---

Ein Ausrufezeichen hebt in der `.gitignore` einen Ausschluss wieder auf. Bei einem ausgeschlossenen **Ordner** klappt das nicht:

```gitignore
# wirkungslos: data.json bleibt ignoriert
plugins/
!plugins/*/data.json
```

Git sieht in einen ausgeschlossenen Ordner gar nicht erst hinein, aus Gründen der Geschwindigkeit. Regeln für Dateien darin werden deshalb nie geprüft. Eine Fehlermeldung gibt es nicht.

Die Lösung: nicht den Ordner ausschließen, sondern seinen **Inhalt**.

```gitignore
plugins/*/*
!plugins/*/data*.json
```

So bleibt der Ordner selbst sichtbar, und die Ausnahme greift. Das Beispiel behält die Einstellungen von Programmerweiterungen im Repository und lässt ihren Code draußen.

## Nachsehen, welche Regel greift

```bash
git check-ignore -v plugins/a/data.json
```

```text
.gitignore:1:plugins/	plugins/a/data.json
```

Die Ausgabe nennt Datei, Zeile und Regel, die entscheidet.

Vor dem Freigeben von Einstellungsdateien lohnt ein Blick hinein: Manche Erweiterungen speichern dort Zugangsdaten.

Geprüft mit Git 2.56.

## Verbindungen

- [[Ein gepushtes Geheimnis muss man austauschen]] – warum der Blick in Einstellungsdateien vorher kommt
- [[Binärdateien lassen ein Git-Repository schnell wachsen]] – ein anderer Grund, Dateien auszuschließen

## Quellen

- Git-Dokumentation: [gitignore, Abschnitt Pattern Format](https://git-scm.com/docs/gitignore)
