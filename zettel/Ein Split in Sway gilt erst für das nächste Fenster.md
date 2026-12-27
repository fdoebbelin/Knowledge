---
id: 202612270731
title: Ein Split in Sway gilt erst für das nächste Fenster
type: zettel
tags:
  - linux/sway
created: 2026-12-27
---

Wer in Sway `swaymsg splith` eingibt, sieht meist: nichts. Der Befehl teilt den Bildschirm nicht, sondern legt fest, wo das **nächste** Fenster neben dem gerade fokussierten erscheint. Leere Kacheln kennt Sway nicht.

| Befehl | Standardtaste | Das nächste Fenster kommt |
|---|---|---|
| `splith` | `$mod+b` | neben das fokussierte |
| `splitv` | `$mod+v` | unter das fokussierte |

Teilen und Öffnen in einem Schritt:

```bash
swaymsg 'splith; exec foot'
```

Die Anführungszeichen sind nötig. Sonst deutet die Shell das Semikolon selbst und startet `exec foot` als eigenen Befehl.

Dass der Split gesetzt ist, zeigt der Fensterbaum aus `swaymsg -t get_tree` im Feld `layout`. Bei Fenstern mit sichtbarem Rahmen färbt Sway außerdem die Seite ein, an der das nächste Fenster erscheint.

Getestet mit Sway 1.12: Nach `splitv` blieb das einzige Fenster unverändert, erst das zweite erschien darunter.

## Verbindungen

- [[Ob ein Split horizontal heißt, hängt vom Programm ab]] – was `h` und `v` in anderen Programmen bedeuten
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – warum Sway die Bereiche innerhalb eines Terminals nicht teilen kann
- [[Sway-Regeln lassen sich in einer zweiten, unsichtbaren Sway-Instanz testen]] – so wurde das Verhalten geprüft
- [[stacking stapelt die Titelleisten untereinander, tabbed legt sie nebeneinander]] – die Anordnungen, die nur ein Fenster zeigen

## Quellen

- Handbuchseite `sway(5)`
- Eigener Test, 2026-12-27
