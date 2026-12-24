---
id: 202612241606
title: Der Display-Manager bestimmt mit, welchen PATH die Sitzung bekommt
type: zettel
tags:
  - linux/sway
  - linux/systemd
created: 2026-12-24
---

Nach dem Wechsel des Anmeldebildschirms finden Programme plötzlich andere Programme nicht mehr, obwohl niemand am `PATH` etwas geändert hat. Die Ursache liegt darin, wie der Display-Manager die Sitzung startet und welche Dateien er dabei liest.

| Datei | wer sie liest |
|---|---|
| `~/.bash_profile` | nur bash als Login-Shell |
| `~/.profile` | bash als Login-Shell, falls `~/.bash_profile` und `~/.bash_login` fehlen; andere Shells wie `sh`; greetd |
| `/etc/profile` | Login-Shells; greetd |

**greetd** liest laut Handbuch `/etc/profile` und `~/.profile` (Einstellung `source_profile`), aber nicht `~/.bash_profile`. Startet ein anderer Display-Manager die Sitzung über eine Login-bash, gilt dort `~/.bash_profile`. Nach dem Wechsel von SDDM zu greetd fehlten deshalb `~/.local/bin` und Homebrew in der ganzen Sitzung.

## So zeigte es sich

- Das Terminal foot ging sofort wieder zu. In der `foot.ini` stand `shell=nu` ohne Pfad, und `nu` liegt in `~/.local/bin`. `foot --check-config` meldete nichts.
- In Nushell schlug ein Hook fehl: `Command zoxide not found`.

## Unabhängig vom Display-Manager

Den `PATH` der Sitzung legt man besser in `environment.d` fest und meldet sich neu an:

```ini
# ~/.config/environment.d/10-path.conf
PATH=$HOME/.local/bin:$PATH:/home/linuxbrew/.linuxbrew/bin
```

Homebrew steht hinten, damit es gleichnamige Programme des Systems nicht verdeckt. Unter Fedora wertet `start-sway` diese Dateien aus. Für die Shell des Terminals ist ein voller Pfad in der `foot.ini` die sicherste Lösung.

Beobachtet auf Fedora Sway Atomic 45. Nach dem Eintrag in `environment.d` und neuer Anmeldung war der Fehler behoben. Dass foot am `PATH` scheiterte, ist aus den Umständen geschlossen und nicht einzeln nachgewiesen.

## Verbindungen

- [[Umgebungsvariablen für die Sway-Sitzung gehören in environment.d]] – der empfohlene Ort im Einzelnen
- [[Nur ein Display-Manager kann aktiviert sein]] – der Wechsel selbst
- [[Nushell führt die Skripte aus profile.d nicht aus]] – ein anderer Grund für fehlende Variablen
- [[Der Anmeldebildschirm kennt die Einstellungen der Sitzung nicht]] – was beim Wechsel sonst noch auffällt

## Quellen

- Handbuchseite [greetd(5)](https://man.archlinux.org/man/greetd.5.en)
- Handbuchseite `bash(1)`, Abschnitt INVOCATION
- Eigene Beobachtung, 2026-12-22
