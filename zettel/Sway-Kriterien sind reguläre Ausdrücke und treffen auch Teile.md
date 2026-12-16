---
id: 202612161052
title: Sway-Kriterien sind reguläre Ausdrücke und treffen auch Teile
type: zettel
tags:
  - linux/sway
created: 2026-12-16
---

In einer Sway-Regel wie

```text
for_window [app_id="obsidian"] floating enable
```

ist der Wert in Anführungszeichen kein fester Name, sondern ein **regulärer Ausdruck** (PCRE2). Die Regel greift, sobald der Ausdruck irgendwo in der `app_id` vorkommt. Sie trifft deshalb auch das Obsidian-Flatpak, das sich unter Wayland als `md.obsidian.Obsidian` meldet. Dasselbe gilt für `class`, `title` und weitere Kriterien.

Das hat zwei Seiten:

- **Nützlich:** Eine alte Regel mit kurzem Namen wirkt oft weiter, wenn ein Programm seine Kennung ändert.
- **Gefährlich:** Sie trifft auch Fenster, die nicht gemeint sind – jedes Programm, in dessen Kennung das Wort vorkommt.

Wer genau ein Programm meint, verankert den Ausdruck mit `^` und `$`:

```text
for_window [app_id="^md\.obsidian\.Obsidian$"] floating enable
```

Ein Punkt steht in regulären Ausdrücken für ein beliebiges Zeichen, `\.` für den Punkt selbst.

Welche `app_id` ein Fenster tatsächlich hat, zeigt der Fensterbaum:

```bash
swaymsg -t get_tree | grep -E '"(app_id|class)"'
```

Getestet mit Sway 1.11 in einer unsichtbaren Instanz (2026-12-16): Ein Fenster mit der `app_id` `md.obsidian.Obsidian` traf `app_id="obsidian"`, aber nicht `app_id="^obsidian$"`.

## Verbindungen

- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – welches Merkmal eine Regel überhaupt braucht
- [[Sway-Regeln lassen sich in einer zweiten, unsichtbaren Sway-Instanz testen]] – so wurde das Verhalten geprüft

## Quellen

- Sway-Handbuch: [sway(5)](https://github.com/swaywm/sway/blob/master/sway/sway.5.scd), Abschnitt „Criteria“
- Eigener Test, 2026-12-16
