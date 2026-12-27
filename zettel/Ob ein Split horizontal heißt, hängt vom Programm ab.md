---
id: 202612270732
title: Ob ein Split horizontal heißt, hängt vom Programm ab
type: zettel
tags:
  - shell/terminal
created: 2026-12-27
---

Ein Fenster „horizontal teilen“ kann zweierlei heißen: Die beiden Hälften liegen auf einer waagerechten Linie **nebeneinander**, oder die **Trennlinie** verläuft waagerecht und die Hälften liegen übereinander. Beide Lesarten sind verbreitet:

| Programm | nebeneinander | übereinander | benannt nach |
|---|---|---|---|
| Sway | `splith` | `splitv` | Anordnung der Fenster |
| tmux | `split-window -h` | `split-window -v` | Anordnung der Fenster |
| Vim | `:vsplit` | `:split` | Trennlinie |
| Helix | `:vsplit` | `:hsplit` | Trennlinie |

Wer Sway oder tmux zusammen mit Vim oder Helix benutzt, hat also für dasselbe Bild einmal ein `h` und einmal ein `v` im Befehl.

**Merkhilfe:** Fenstermanager und Multiplexer fragen „In welcher Richtung liegen die Fenster?“, Editoren fragen „Wie verläuft der Strich?“. Bei einem neuen Programm hilft nur ausprobieren.

Sway ist getestet, die übrigen Angaben stammen aus den Dokumentationen.

## Verbindungen

- [[Ein Split in Sway gilt erst für das nächste Fenster]] – warum `splith` allein nichts sichtbar ändert
- [[Ein Terminal-Multiplexer lässt Programme weiterlaufen, wenn das Fenster zugeht]] – das Programm, das innerhalb eines Terminals teilt

## Quellen

- Handbuchseiten `sway(5)` und `tmux(1)`
- Vim: [windows.txt](https://vimhelp.org/windows.txt.html)
- Helix: [Commands](https://docs.helix-editor.com/commands.html) und [Keymap](https://docs.helix-editor.com/keymap.html)
