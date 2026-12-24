---
id: 202612161054
title: Homebrew-Programme laufen in einer Toolbx über einen Symlink ins Host-Dateisystem
type: zettel
tags:
  - linux/atomic
  - linux/toolbx
created: 2026-12-16
---

Homebrew installiert unter Linux nach `/home/linuxbrew/.linuxbrew`, also außerhalb des eigenen Home-Verzeichnisses. Ein Toolbx-Container bindet nur das eigene Home ein. Programme wie zoxide, Helix oder yazi fehlen dort, obwohl die geteilte Shell-Konfiguration den Homebrew-Ordner in den `PATH` schreibt.

## Der Host ist trotzdem da

Toolbx hängt das gesamte Dateisystem des Hosts unter `/run/host` ein. Die Programme sind dort sichtbar:

```text
/run/host/var/home/linuxbrew/.linuxbrew/bin/zoxide
```

Direkt aufrufen lassen sie sich über diesen Pfad aber nicht. Homebrew-Programme erwarten ihren eigenen Lader am festen Pfad `/home/linuxbrew/.linuxbrew/lib/ld.so`, und den gibt es im Container nicht. Die Meldung lautet `cannot execute: required file not found`.

## Abhilfe: ein Symlink im Container

```bash
toolbox run -c <container> sudo ln -sT /run/host/var/home/linuxbrew /home/linuxbrew
```

Damit stimmen alle Pfade wieder: der `PATH`, der Lader und die Bibliotheken. Die Homebrew-Programme laufen in derselben Version wie auf dem Host, am Host ändert sich nichts. Rückweg:

```bash
toolbox run -c <container> sudo rm /home/linuxbrew
```

## Woran man den fehlenden Symlink erkennt

Am häufigsten zeigt er sich beim Start von Nushell. Deren Konfiguration bindet den Hook von zoxide ein, und der ruft bei jedem Verzeichniswechsel `zoxide add` auf. Fehlt das Programm, bricht der Hook ab:

```text
Error: nu::shell::external_command
  × External command failed
    ╭─[~/.local/share/nushell/vendor/autoload/zoxide.nu:23:24]
    ·   code: {|_, dir| ^zoxide add -- $dir}
    ·                    ───┬──
    ·                       ╰── Command `zoxide` not found
```

Nach dem Symlink verschwindet die Meldung.

## Einschränkungen

- Der Symlink gilt nur für diesen einen Container. Wird er neu angelegt, fehlt auch der Symlink.
- Homebrew steht im `PATH` meist vor `/usr/bin`. Gibt es ein Programm in beiden, kommt es dann von Homebrew. In einem Container, in dem Software gebaut wird, kann das stören; dort ist das Fedora-Paket die ruhigere Wahl (`sudo dnf install zoxide`), auch wenn es älter ist. Welches gewinnt, zeigt in Nushell `which -a <programm>`.

## Im Container nach hinten stellen

Den Vorrang kann die geteilte Konfiguration selbst regeln: Auf dem Host steht Homebrew vorn, im Container hinten. Dort gewinnt dann das Fedora-Paket, und Homebrew liefert nur, was fehlt.

```nu
let brew = '/home/linuxbrew/.linuxbrew/bin'
if ($brew | path exists) {
    $env.PATH = if ('/run/.containerenv' | path exists) {
        $env.PATH | append $brew
    } else {
        $env.PATH | prepend $brew
    }
}
```

Steht der Ordner schon im `PATH`, etwa von einer vorher gestarteten Bash geerbt, bleibt der frühere Eintrag an seiner Stelle.

Getestet auf Fedora Sway Atomic 44 mit `fedora-toolbox:44`: zoxide 0.11.0, Helix und yazi starteten in der Toolbox, `z` sprang in Nushell wie erwartet. Fehlermeldung und Abhilfe am 2026-12-16 in einem Wegwerf-Container nachgestellt.

## Verbindungen

- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – warum Homebrew im Container zunächst fehlt
- [[Toolbx ist keine Sandbox]] – warum das übrige Host-Dateisystem trotzdem unter `/run/host` erreichbar ist
- [[Datei nicht gefunden bei einem vorhandenen Programm meint oft den fehlenden Lader]] – warum der Weg über `/run/host` allein nicht reicht
- [[Auf Fedora Atomic ist das Verzeichnis home ein Symlink]] – warum der Zielpfad mit `/var/home` beginnt
- [[Eine Änderung an einer Toolbx probiert man in einem Wegwerf-Container aus demselben Image aus]] – wie die Abhilfe vorher geprüft wurde
- [[toolbox run führt jeden Befehl über eine Login-bash aus]] – wie die `.bashrc` nur in Containern mit diesem Symlink zu Nushell wechselt
- [[Eine Markerdatei zeigt an, dass die Shell im Toolbx-Container läuft]] – die Abfrage, mit der die Konfiguration den Container erkennt
- [[Das Init-Skript von Starship enthält den festen Pfad des Programms]] – derselbe Umweg für ein einzelnes Programm aus dem Basisabbild

## Quellen

- Eigener Test, 2026-12-14 und 2026-12-16
