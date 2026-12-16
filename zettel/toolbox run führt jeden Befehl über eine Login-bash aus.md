---
id: 202612151109
title: toolbox run führt jeden Befehl über eine Login-bash aus
type: zettel
tags:
  - linux/toolbx
  - shell
created: 2026-12-15
---

`toolbox run <befehl>` führt einen Befehl im Container aus, ohne dass man ihn betritt. Dabei wird nicht der Befehl selbst gestartet, sondern eine bash als Login-Shell, die ihn ausführt. Das zeigt `toolbox --log-level debug run …`: Am Ende steht `capsh --caps= -- --login -c 'exec "$@"'`, und `capsh --` startet immer `/bin/bash`. Die Login-Shell aus `/etc/passwd` spielt dabei keine Rolle.

Eine Login-bash liest `~/.bash_profile`, und die bindet auf Fedora üblicherweise die `~/.bashrc` ein. Was dort steht, läuft also bei **jedem** `toolbox run` mit, auch ohne Terminal: in Skripten, in Timern oder wenn ein KI-Agent den Befehl absetzt.

## Die typische Falle

Wechselt die `.bashrc` im Container per `exec` zu Nushell, scheitert jeder Aufruf ohne Terminal:

```text
Error:   × Nushell launched as a REPL, but STDIN is not a TTY
```

Abhilfe ist eine Abfrage, ob die Shell interaktiv ist. In einer bash mit `-c` fehlt das `i` in `$-`:

```bash
if [[ $- == *i* ]] && [ -f /run/.toolboxenv ] && [ -x "$HOME/.local/bin/nu" ] && [ -z "$NU_ACTIVE" ]; then
    exec "$HOME/.local/bin/nu"
fi
```

Hängt die Nushell-Konfiguration an Homebrew-Programmen, etwa am Hook von zoxide, gehört eine weitere Bedingung dazu: `[[ -x /home/linuxbrew/.linuxbrew/lib/ld.so ]]`. Den Lader von Homebrew gibt es nur in Containern, in denen der Symlink auf das Host-Verzeichnis steht. Dort wechselt bash zu Nushell, in allen anderen bleibt sie bash, statt beim Start von Nushell mit einem Fehler zu enden. So gilt derselbe Block ohne Containernamen für jede Toolbx.

Lässt sich die `.bashrc` nicht ändern, kann man den Container auch an toolbox vorbei ansprechen. Dann fehlt allerdings, was toolbox sonst einrichtet: Ohne `--user` läuft der Befehl als root, und `HOME` muss man selbst setzen.

```bash
podman start <container>
podman exec --user "$USER" -e HOME="$HOME" <container> bash -c 'dnf history list'
```

Der Aufruf mit Debug-Ausgabe, die Fehlermeldung und `podman exec` sind getestet (Fedora Sway Atomic 44, 2026-12-15). Mit der Abfrage auf `$-` läuft `toolbox run` ohne Terminal wieder durch; der Wechsel zu Nushell bei `toolbox enter` ist danach nicht eigens geprüft.

## Verbindungen

- [[Toolbx übernimmt die Login-Shell vom Host]] – dort steht der Wechsel per `.bashrc`, der hier zur Falle wird
- [[Eine Markerdatei zeigt an, dass die Shell im Toolbx-Container läuft]] – die zweite Bedingung im Beispiel
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – warum Host und Container dieselbe `.bashrc` lesen
- [[Homebrew-Programme laufen in einer Toolbx über einen Symlink ins Host-Dateisystem]] – der Symlink, an dem die Bedingung mit `ld.so` hängt

## Quellen

- Handbuchseite `capsh(1)`
- Eigener Test, 2026-12-15 und 2026-12-16 (Bedingung mit `ld.so`)
