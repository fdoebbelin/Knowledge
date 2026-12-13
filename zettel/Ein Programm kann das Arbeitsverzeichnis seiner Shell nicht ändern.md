---
id: 202612132142
title: Ein Programm kann das Arbeitsverzeichnis seiner Shell nicht ändern
type: zettel
tags:
  - shell
created: 2026-12-13
---

Jeder Prozess hat sein eigenes Arbeitsverzeichnis. Startet die Shell ein Programm, bekommt es beim Start eine **Kopie** dieser Angabe. Wechselt das Programm danach das Verzeichnis, gilt das nur für es selbst:

```bash
cd /
bash -c 'cd /tmp; echo "Kind: $PWD"'    # Kind: /tmp
echo "Shell: $PWD"                      # Shell: /
```

Deshalb ist `cd` kein eigenständiges Programm, sondern in die Shell eingebaut. Und deshalb steht man nach dem Beenden eines Dateimanagers im Terminal wieder dort, wo man ihn gestartet hat.

## Der Ausweg

Das Programm **teilt** sein letztes Verzeichnis mit, und die Shell wechselt selbst. Der Dateimanager Yazi schreibt es dazu in eine Datei, eine kleine Shell-Funktion liest sie:

```bash
y() {
  local tmp cwd
  tmp="$(mktemp)"
  yazi "$@" --cwd-file="$tmp"
  cwd="$(cat "$tmp")"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && cd -- "$cwd"
  rm -f -- "$tmp"
}
```

Es muss eine Funktion sein. Als eigenes Skript liefe sie wieder in einem Kindprozess, und der Wechsel ginge verloren.

In Nushell gilt die Trennung sogar für eigene Befehle: Ein Verzeichniswechsel in `def` endet mit dem Befehl. Erst `def --env` gibt ihn an die Shell weiter.

Das Verhalten von Bash und Nushell ist getestet, die Bash-Funktion folgt der Anleitung von Yazi.

## Verbindungen

- [[zoxide ordnet Verzeichnisse nach Häufigkeit und Aktualität]] – auch dort sucht das Programm nur das Ziel, den Wechsel macht die Shell
- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – auch die Umgebung kann nur die Shell selbst ändern

## Quellen

- Yazi: [Quick Start, Abschnitt „Shell wrapper“](https://yazi-rs.github.io/docs/quick-start)
- Eigener Test, 2026-12-13
