---
id: 202612161053
title: Sway-Regeln lassen sich in einer zweiten, unsichtbaren Sway-Instanz testen
type: zettel
tags:
  - linux/sway
created: 2026-12-16
---

Um eine Fensterregel oder ein kanshi-Profil auszuprobieren, muss man die eigene Sitzung nicht umbauen oder neu laden. Sway lässt sich ein zweites Mal starten, **ohne Bildschirm und ohne Eingabegeräte**, mit einer eigenen Testkonfiguration:

```bash
env -u WAYLAND_DISPLAY -u DISPLAY -u SWAYSOCK \
  WLR_BACKENDS=headless WLR_LIBINPUT_NO_DEVICES=1 WLR_RENDERER=pixman \
  sway -c test.cfg &
```

| Angabe | Wirkung |
|---|---|
| `env -u …` | Die Testinstanz erbt nichts von der laufenden Sitzung und hält sich nicht für deren Gast. |
| `WLR_BACKENDS=headless` | keine Ausgabe auf einen echten Bildschirm |
| `WLR_LIBINPUT_NO_DEVICES=1` | startet auch ohne Tastatur und Maus |
| `WLR_RENDERER=pixman` | zeichnet in Software, ohne Grafikkarte |

Mit `WLR_HEADLESS_OUTPUTS=2` bekommt die Instanz zwei virtuelle Ausgaben (`HEADLESS-1`, `HEADLESS-2`), etwa um Monitoranordnungen zu prüfen.

## Die Testinstanz ansprechen

`swaymsg` findet Sway über die Variable `SWAYSOCK`. Damit man den Socket der Testinstanz kennt, schreibt die Testkonfiguration ihn beim Start in eine Datei:

```text
exec echo $SWAYSOCK > /pfad/zum/testordner/sock
```

Danach richtet man jeden Befehl ausdrücklich an diesen Socket:

```bash
S=$(cat /pfad/zum/testordner/sock)
SWAYSOCK=$S swaymsg exec "foot --app-id=test"
SWAYSOCK=$S swaymsg -t get_tree
SWAYSOCK=$S swaymsg exit
```

So gestartete Programme öffnen ihre Fenster in der Testinstanz. Ob eine Regel gegriffen hat, zeigt der Fensterbaum. Gut eignet sich eine Regel, die nur eine Markierung setzt (`mark --add treffer`): Sie erscheint im Baum unter `marks`. Auf dieselbe Weise lässt sich `WAYLAND_DISPLAY` in eine Datei schreiben, um etwa kanshi mit der Testinstanz zu verbinden.

## Vorsicht

Ein vergessenes `SWAYSOCK=…` schickt den Befehl an die **eigene** Sitzung; ein `exit` beendet dann sie. Im Skript lohnt deshalb vorher die Prüfung, dass der Socket aus der Datei nicht der eigene ist.

Getestet mit Sway 1.11 auf Fedora Sway Atomic 44 neben einer laufenden Sitzung (2026-12-16).

## Verbindungen

- [[Sway-Kriterien sind reguläre Ausdrücke und treffen auch Teile]] – ein Ergebnis aus einem solchen Test
- [[Eine Sway-Fensterregel greift auch, wenn der Titel sich später ändert]] – ebenfalls eine Frage, die sich so klären lässt
- [[kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres]] – ein Test mit zwei virtuellen Ausgaben

## Quellen

- Eigener Test, 2026-12-13 und 2026-12-16
