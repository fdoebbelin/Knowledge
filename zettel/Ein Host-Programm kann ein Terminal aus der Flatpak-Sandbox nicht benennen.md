---
id: 202612132146
title: Ein Host-Programm kann ein Terminal aus der Flatpak-Sandbox nicht benennen
type: zettel
tags:
  - linux/flatpak
  - shell
created: 2026-12-13
---

Ein Terminalprogramm legt für jede Shell ein Pseudoterminal an, kurz PTY. Es erscheint als Gerät unter `/dev/pts`, etwa `/dev/pts/0`.

Läuft das Terminalprogramm als Flatpak, hat es ein **eigenes** `/dev/pts`. Die Nummer gilt nur innerhalb der Sandbox. Startet es die Shell dann auf dem Host, bekommt diese Shell zwar ein funktionierendes Terminal, aber keines, das sie im `/dev/pts` des Hosts wiederfindet:

| Aufruf im selben Terminal | Antwort |
|---|---|
| `tty` in der Sandbox | `/dev/pts/0` |
| `tty` auf dem Host, gestartet mit `flatpak-spawn --host` | `tty: TTY-Namensfehler: Kein passendes Gerät gefunden` |

Ein- und Ausgabe funktionieren trotzdem. Probleme bekommen nur Programme, die den **Namen** des Terminals brauchen. Ein Beispiel ist die Zeile `GPG_TTY=$(tty)`, die Fedora beim Start einer Bash-Shell ausführt: Sie erzeugt die Meldung und liefert keinen brauchbaren Wert.

## Praktisch

Die Meldung ist kein Fehler in der Shell-Konfiguration. Sie verschwindet, wenn das Terminalprogramm nicht als Flatpak läuft, sondern direkt auf dem Host, zum Beispiel als Programmdatei im Home-Verzeichnis.

Nachgestellt auf Fedora Sway Atomic 44 mit einem beliebigen Flatpak, nicht mit dem Terminalprogramm, bei dem die Meldung zuerst auffiel.

## Verbindungen

- [[Nushell führt die Skripte aus profile.d nicht aus]] – `GPG_TTY` kann auch aus einem anderen Grund fehlen
- [[Ein Flatpak-Programm braucht für Wayland den passenden Socket]] – eine andere Folge der Sandbox
- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – wo ein Programm ohne Flatpak seinen Platz hat

## Quellen

- Eigener Test, 2026-12-13
