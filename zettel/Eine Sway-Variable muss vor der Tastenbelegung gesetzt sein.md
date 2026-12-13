---
id: 202612132156
title: Eine Sway-Variable muss vor der Tastenbelegung gesetzt sein
type: zettel
tags:
  - linux/sway
created: 2026-12-13
---

In der Sway-Konfiguration steht oft eine Variable für das Terminalprogramm:

```text
set $term foot
bindsym $mod+Return exec $term
```

Wer das Programm wechseln will, hängt gern eine zweite `set`-Zeile in einer eigenen Datei an. Die Tastenbelegung ändert sich dadurch nicht: Sway liest die Konfiguration von oben nach unten und setzt den Wert schon beim Lesen der `bindsym`-Zeile ein. Eine spätere Änderung erreicht sie nicht mehr.

Es gibt zwei Auswege:

- die ursprüngliche `set`-Zeile ändern, wenn die Datei einem gehört,
- nach dem neuen `set` auch die Belegung wiederholen:

```text
set $term <neues-terminal>
bindsym --no-warn $mod+Return exec $term
```

`--no-warn` unterdrückt den Hinweis, dass die Belegung eine vorhandene ersetzt. Der zweite Weg passt, wenn die Vorgabe aus einer Systemdatei kommt, die man nur einbindet.

## Ausnahme: exec

Für Programme, die Sway beim Start ausführt, gilt das nicht. Im Test lieferten zwei `exec`-Zeilen mit einem `set` dazwischen **beide** den zuletzt gesetzten Wert. Sway merkt sich diese Zeilen und führt sie erst aus, wenn die ganze Konfiguration gelesen ist.

Das Verhalten von `exec` ist mit Sway 1.11 getestet. Das von `bindsym` stammt aus dem Handbuch und aus einer Konfiguration, in der die Belegung deshalb wiederholt wird.

## Verbindungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – warum die Vorgabe oft in einer Datei steht, die man nicht ändert

## Quellen

- Sway-Handbuch: [sway(5)](https://github.com/swaywm/sway/blob/master/sway/sway.5.scd), Befehl `set`
- Eigener Test, 2026-12-13
