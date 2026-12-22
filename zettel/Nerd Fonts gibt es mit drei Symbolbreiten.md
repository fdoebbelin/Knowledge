---
id: 202612221428
title: Nerd Fonts gibt es mit drei Symbolbreiten
type: zettel
tags:
  - shell/terminal
created: 2026-12-22
---

Eine **Nerd Font** ist eine gewöhnliche Schrift, in die zusätzliche Symbole eingebaut wurden: Ordner, Git-Zeichen, Logos von Programmiersprachen. Prompts wie Starship und viele Terminalprogramme verwenden sie. Die Symbole liegen in Unicode-Bereichen für private Nutzung. Ohne passende Schrift erscheinen leere Kästchen.

Jede Schriftfamilie gibt es in drei Varianten, die sich in der Breite der Symbole unterscheiden:

| Namenszusatz | Kürzel | Symbole | geeignet für |
|---|---|---|---|
| `Nerd Font Mono` | NFM | genau eine Zeichenbreite | Terminals, die feste Breiten verlangen |
| `Nerd Font` | NF | größer, meist etwa anderthalb Zeichen | die meisten Terminals |
| `Nerd Font Propo` | NFP | jede in ihrer eigenen Breite | Statusleisten, Oberflächen, Präsentationen |

Im Terminal ist **Mono** die sichere Wahl: Es verschiebt sich nichts, dafür sind die Symbole kleiner. Werden Symbole abgeschnitten oder überdecken sie das nächste Zeichen, liegt es oft an der Variante.

Die ungepatchte Schrift aus der Paketverwaltung reicht nicht. `jetbrains-mono-fonts` in Fedora etwa ist die normale JetBrains Mono ohne die Symbole.

## Verbindungen

- [[Eine Schriftart muss dort installiert sein, wo das Terminal läuft]] – der häufigste Grund, warum trotz Installation Kästchen erscheinen
- [[Eine Schriftgröße in Punkt ist um ein Drittel größer als dieselbe Zahl in Pixel]] – die zweite Überraschung beim Einstellen einer Schrift

## Quellen

- Nerd Fonts: [FAQ and Troubleshooting](https://github.com/ryanoasis/nerd-fonts/wiki/FAQ-and-Troubleshooting)
