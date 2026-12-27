---
id: 202612271240
title: stacking stapelt die Titelleisten untereinander, tabbed legt sie nebeneinander
type: zettel
tags:
  - linux/sway
created: 2026-12-27
---

Sway kennt neben den Splits zwei Anordnungen, in denen ein Container nur **ein** Fenster zeigt. Die übrigen Fenster schrumpfen auf ihre Titelleiste. Der Unterschied liegt allein darin, wo diese Leisten stehen:

| | `stacking` | `tabbed` |
|---|---|---|
| Titelleisten | untereinander, je Fenster eine Zeile | nebeneinander in einer Zeile |
| Platz für den Inhalt | schrumpft mit jedem Fenster | bleibt gleich |
| lange Titel | voll lesbar | werden gekürzt |
| Wechsel per Tastatur | `focus up` / `focus down` | `focus left` / `focus right` |

`stacking` lohnt sich, wenn die Titel wichtig sind und es wenige Fenster sind. `tabbed` passt zu Programmen, die viel Höhe brauchen, etwa einem Editor.

Umgeschaltet wird mit `layout stacking` und `layout tabbed`, in der Vorgabe auf `$mod+s` und `$mod+w`. `$mod+e` schaltet zwischen den beiden Splits um und führt so auch aus `stacking` und `tabbed` zurück.

## Die Anordnung gehört zum Container

Die Anordnung ist keine Eigenschaft eines Fensters, sondern des Containers, in dem es steckt. Liegt ein Fenster allein auf dem Arbeitsbereich, ändert `layout tabbed` deshalb den ganzen Arbeitsbereich, und jedes neue Fenster kommt als weiterer Reiter dazu. Container lassen sich schachteln, ein Reiter kann also selbst wieder geteilt sein.

Die Beschreibung der beiden Anordnungen ist an sway(5) geprüft. Die Tastenkürzel stammen aus der mitgelieferten Beispielkonfiguration.

## Verbindungen

- [[Ein Split in Sway gilt erst für das nächste Fenster]] – die geteilten Anordnungen und wie sie wirken
- [[In Sway gehört die Titelleiste zum Rahmen]] – in beiden Anordnungen bleibt die Titelleiste als Reiter sichtbar
- [[Sway lässt ein Fenster nur von selbst schweben, wenn es ein Elternfenster oder eine feste Größe meldet]] – warum zusätzliche Fenster oft in den Container rutschen

## Quellen

- Sway-Handbuch: [sway(5)](https://github.com/swaywm/sway/blob/master/sway/sway.5.scd), Befehl `layout`
