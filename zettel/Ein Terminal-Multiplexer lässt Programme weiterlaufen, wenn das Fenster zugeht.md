---
id: 202612270726
title: Ein Terminal-Multiplexer lässt Programme weiterlaufen, wenn das Fenster zugeht
type: zettel
tags:
  - shell/terminal
  - ki/agenten
created: 2026-12-27
---

Normalerweise hängt ein Programm an dem Terminal, in dem es gestartet wurde: Schließt man das Fenster oder reißt die SSH-Verbindung ab, endet meist auch das Programm.

Ein **Terminal-Multiplexer** wie tmux, Zellij oder herdr schiebt einen Server dazwischen. Der Server hält die Shells und Programme, das Fenster zeigt sie nur an. Man kann sich trennen (*detach*) und später wieder verbinden (*attach*), auch von einem anderen Rechner per SSH. Nebenbei teilt er ein Fenster in mehrere Bereiche.

Das lohnt sich für alles, was lange läuft: ein Build auf einem Server, eine Datensicherung, ein Coding-Agent. herdr ist auf Agenten zugeschnitten und zeigt zusätzlich an, welcher arbeitet und welcher auf eine Antwort wartet.

**Die Grenze:** Endet der Server, enden auch die Programme darin, etwa bei einem Neustart des Rechners. Was danach zurückkommt, ist wiederhergestellt, nicht weitergelaufen. herdr baut zum Beispiel die Anordnung wieder auf und lässt unterstützte Agenten ihr Gespräch fortsetzen. Ein halb fertiger Build ist trotzdem verloren.

## Pseudoterminal und Multiplexer

Jeder Bereich bekommt vom Server ein eigenes **Pseudoterminal**. Das ist die Verbindung, über die ein Programm mit einem Terminal spricht. Unter Windows heißt diese Technik ConPTY. Sie versorgt genau eine Sitzung und ersetzt keinen Multiplexer.

Viele Terminalprogramme bringen eigene Tabs und Splits mit. Übernimmt der Multiplexer das Teilen, schaltet man sie besser ab, sonst gibt es zwei Ebenen mit konkurrierenden Tastenkürzeln. Im Terminal Rio:

```toml
[navigation]
mode = "Plain"
use-split = false
```

Die Angaben zu herdr, ConPTY und Rio folgen den Dokumentationen und sind nicht selbst getestet.

## Verbindungen

- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – der passende Weg für Dienste, die niemand bedienen muss
- [[Ein Fenstermanager sieht nur Fenster, nicht was ein Programm darin zeichnet]] – warum die Bereiche eines Multiplexers für den Desktop unsichtbar sind
- [[Ob ein Split horizontal heißt, hängt vom Programm ab]] – die Namen beim Teilen eines Bereichs
- [[Git-Worktrees geben jedem Agenten ein eigenes Arbeitsverzeichnis]] – die Trennung der Dateien, wenn mehrere Agenten zugleich laufen

## Quellen

- herdr: [Session state and restore](https://herdr.dev/tui/docs/session-state/)
- Microsoft: [Creating a Pseudoconsole session](https://learn.microsoft.com/en-us/windows/console/creating-a-pseudoconsole-session)
- Rio: [Configuration](https://rioterm.com/docs/config)
