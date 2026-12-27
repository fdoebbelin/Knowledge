---
id: 202612271146
title: Sway führt exec-Befehle mit sh aus, nicht mit der eigenen Shell
type: zettel
tags:
  - linux/sway
  - shell/nushell
created: 2026-12-27
herkunft: 02-Tech/Linux/Fedora/Hyprland Konfiguration.md
---

Was in der Sway-Konfiguration hinter `exec`, `exec_always` oder `bindsym … exec` steht, übergibt Sway als Ganzes an `sh -c`. Welche Shell man selbst im Terminal benutzt, spielt dabei keine Rolle. Im Quelltext steht das wörtlich:

```c
execlp("sh", "sh", "-c", cmd, (void*)NULL);
```

Für `swaymsg exec …` gilt dasselbe, denn es ist derselbe Befehl.

## Was daraus folgt

- In einer `exec`-Zeile gilt **POSIX-Syntax**: `$(…)`, `&&`, `||`, `VAR=wert programm`, `>/dev/null`.
- Nushell-Syntax geht dort nicht. `$env.HOME`, `| from json` oder `with-env` kennt `sh` nicht. Die Zeile scheitert dann, und die Fehlermeldung landet nicht auf dem Bildschirm, sondern höchstens im Protokoll der Sitzung.
- Was mehr als eine Zeile braucht, gehört in ein eigenes Skript mit Shebang (`#!/usr/bin/env nu`). Die `exec`-Zeile ruft nur noch das Skript auf, und die Shell darin wählt man selbst.

## Erst Sway, dann sh

Bevor `sh` die Zeile sieht, ersetzt Sway seine **eigenen** Variablen, also die mit `set $name …` angelegten. Ein `$`, hinter dem keine Sway-Variable steht, bleibt stehen und wird erst von `sh` ausgewertet. Ein doppeltes `$$` macht Sway zu einem einfachen `$`. Heißt eine Umgebungsvariable zufällig wie eine Sway-Variable, gewinnt also Sway.

Am Quelltext von Sway geprüft (`exec_always.c`, `do_var_replacement` in `config.c`), nicht ausprobiert. Die Altnotiz nannte dasselbe Verhalten für Hyprland, das ist hier nicht geprüft.

## Verbindungen

- [[toolbox run führt jeden Befehl über eine Login-bash aus]] – auch dort bestimmt nicht die eigene Shell, wer den Befehl auswertet
- [[Umgebungsvariablen für die Sway-Sitzung gehören in environment.d]] – Variablen für alle Programme setzt man besser dort als in jeder `exec`-Zeile
- [[Eine Sway-Variable muss vor der Tastenbelegung gesetzt sein]] – wann Sway seine eigenen Variablen ersetzt

## Quellen

- Sway-Quelltext: [`sway/commands/exec_always.c`](https://github.com/swaywm/sway/blob/master/sway/commands/exec_always.c), [`sway/config.c`](https://github.com/swaywm/sway/blob/master/sway/config.c), Stand 2026-12-27
