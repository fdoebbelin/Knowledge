---
id: 202612241540
title: Das Init-Skript von Starship enthält den festen Pfad des Programms
type: zettel
tags:
  - shell/nushell
  - linux/atomic
created: 2026-12-24
---

Starship bindet man in Nushell über ein erzeugtes Skript ein:

```nu
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")
```

In diesem Skript steht nicht `starship`, sondern der **absolute Pfad** des Programms, das es erzeugt hat, etwa `^/usr/bin/starship prompt`. Der `PATH` spielt danach keine Rolle mehr. Zieht das Programm um, muss man das Skript neu erzeugen.

## Warum das in Toolbx stört

Das Skript liegt im Home, und das teilen sich Host und Container. Ist Starship im Basisabbild des Hosts installiert, lädt Nushell im Container dasselbe Skript, `/usr/bin/starship` fehlt dort aber.

Zwei Wege:

- **Starship ins Home legen**, etwa nach `~/.local/bin`, und das Skript neu erzeugen. Der Pfad gilt dann überall.
- **Im Container einen Symlink anlegen**, wenn Starship aus dem Abbild kommen soll:

```bash
sudo ln -s /run/host/usr/bin/starship /usr/bin/starship
```

Ein neu angelegter Container braucht den Symlink wieder.

## Nur bei genügsamen Programmen

Ein Host-Programm läuft so mit den Bibliotheken des **Containers**. Bei Starship geht das gut, weil es nur glibc und `libgcc_s` braucht und mit einer alten glibc zufrieden ist (ab 2.18). Bei Programmen mit vielen Bibliotheken ist der Weg nicht verlässlich. Was eines braucht, zeigt `ldd`.

Getestet am 2026-12-24: Starship 1.28.1 von einem Host mit Fedora 45 startete über den Symlink in Wegwerf-Containern mit `fedora-toolbox:42` und `:44`.

## Verbindungen

- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – warum das Skript im Container ankommt, das Programm aber nicht
- [[Homebrew-Programme laufen in einer Toolbx über einen Symlink ins Host-Dateisystem]] – derselbe Weg für einen ganzen Ordner voller Programme
- [[Statisch gelinkte musl-Binaries sind unabhängig von der glibc-Version]] – Programme, bei denen sich die Frage nach Bibliotheken nicht stellt

## Quellen

- Starship: [Installation](https://starship.rs/guide/)
- Eigener Test, 2026-12-24
