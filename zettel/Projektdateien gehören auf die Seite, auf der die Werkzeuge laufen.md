---
id: 202612130906
title: Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen
type: zettel
tags:
  - windows/wsl
created: 2026-12-13
---

Unter WSL 2 gibt es zwei Dateisysteme: das von Windows, in Linux sichtbar unter `/mnt/c`, und das eigene von Linux, in Windows sichtbar unter `\\wsl.localhost\<Distribution>`. Beide Seiten können auf beide zugreifen. Der Weg hinüber ist aber langsam.

Microsoft rät deshalb, nicht ohne Grund über die Grenze zu arbeiten:

| Werkzeuge laufen | Projekt liegt |
|---|---|
| in Linux (Git, Compiler, Paketmanager in WSL) | im Linux-Dateisystem, etwa `~/projekte` |
| in Windows | auf `C:` |

## Wie groß der Unterschied ist

WSL 2 ist eine virtuelle Maschine. Jeder Zugriff auf `/mnt/c` geht über ein Netzwerkdateisystem (`9p`) zum Host. Bei einer großen Datei fällt das wenig auf, bei vielen kleinen sehr. Eine einzelne Messung mit 2000 kleinen Dateien, geschrieben und wieder gelesen aus WSL:

| Ort | Dauer |
|---|---|
| Linux-Dateisystem | 0,14 s |
| `/mnt/c` | 16,3 s |

Genau dieses Muster haben Git, `node_modules` und Übersetzungsläufe.

## Wenn beide Seiten beteiligt sind

Braucht ein Projekt Werkzeuge von beiden Seiten, entscheidet das empfindlichere. Das ist das Programm, das viele kleine Dateien anfasst oder auf Änderungen wartet. Oft ist es einfacher, das andere Werkzeug ebenfalls auf diese Seite zu holen.

Gemessen im Dezember 2026 mit WSL 2.7.11. Die Zahlen hängen stark vom Rechner ab, auch ein Virenscanner kann sie beeinflussen.

## Verbindungen

- [[Unter WSL funktioniert Dateiüberwachung nur auf der Seite, auf der die Dateien liegen]] – der zweite Grund, nicht über die Grenze zu arbeiten
- [[Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit]] – warum WSL 2 überhaupt ein getrenntes Dateisystem hat

## Quellen

- Microsoft Learn: [Working across Windows and Linux file systems](https://learn.microsoft.com/en-us/windows/wsl/filesystems)
