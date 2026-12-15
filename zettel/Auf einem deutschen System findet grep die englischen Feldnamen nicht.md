---
id: 202612151105
title: Auf einem deutschen System findet grep die englischen Feldnamen nicht
type: zettel
tags:
  - shell
created: 2026-12-15
---

Anleitungen aus dem Netz werten Befehlsausgaben oft über englische Feldnamen aus:

```bash
lscpu | grep "Model name"
```

Ist das System auf Deutsch eingestellt, bleibt die Ausgabe leer. `lscpu` schreibt dort „Modellname“, und `grep` findet nichts. Ein Fehler wird nicht gemeldet. Auch `df` (Spalte „Dateisystem“) und `date` geben übersetzten Text aus. Nicht jedes Programm tut das: `free` blieb auf dem geprüften System englisch. Darauf verlassen sollte man sich nicht.

## Abhilfe

Für den einzelnen Aufruf die neutrale C-Locale setzen:

```bash
LC_ALL=C lscpu | grep "Model name"
```

`LC_ALL` hat Vorrang vor `LANG` und allen einzelnen `LC_*`-Variablen. Die Einstellung gilt nur für diesen einen Befehl, die Shell bleibt deutsch.

Noch robuster ist ein maschinenlesbares Format, wo es eines gibt, etwa `lscpu -J` oder `lsblk -J` für JSON. Die Regel dahinter: Ausgaben für Menschen werden übersetzt, ein Skript sollte sich deshalb nie auf ihren Wortlaut verlassen.

Getestet mit `LANG=de_DE.UTF-8` auf Fedora Sway Atomic 44.

## Verbindungen

- [[Den Akkustand liest man direkt aus sysfs]] – eine Abfrage, die gar nicht über übersetzte Ausgaben geht
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – eine zweite Art, wie grep in Skripten still versagt

## Quellen

- Eigener Test, 2026-12-15
