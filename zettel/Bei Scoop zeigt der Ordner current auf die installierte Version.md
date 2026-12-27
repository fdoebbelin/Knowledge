---
id: 202612270727
title: Bei Scoop zeigt der Ordner current auf die installierte Version
type: zettel
tags:
  - windows
created: 2026-12-27
---

Der Paketmanager Scoop legt unter Windows jede Version eines Programms in einen eigenen Ordner. Wer einen solchen Pfad fest einträgt, etwa in einem Terminal-Profil, verweist nach dem nächsten Update auf eine alte Version.

Dafür gibt es neben den Versionsordnern den Eintrag `current`. Er ist eine Junction auf die gerade installierte Version, und Scoop stellt ihn bei jedem Update um:

```text
~\scoop\apps\nu\current\nu.exe
```

Ein Profil für das Windows Terminal, das Updates übersteht:

```json
{
    "name": "Nushell",
    "commandline": "%USERPROFILE%\\scoop\\apps\\nu\\current\\nu.exe"
}
```

Bei einer Installation für alle Benutzer (`scoop install --global`) liegen die Programme unter `C:\ProgramData\scoop`.

Scoop legt außerdem **Shims** an, kleine Startprogramme in `~\scoop\shims`, die im `PATH` stehen. Auch ihr Pfad bleibt gleich. Für den Aufruf von Hand sind sie der normale Weg. In einer Konfiguration ist `current` direkter, weil kein weiterer Prozess dazwischensteht.

Eigene Dateien wie ein Symbol für das Profil gehören nicht in den Versionsordner, denn nach dem Update zeigt `current` auf einen anderen.

Die Angaben folgen der Dokumentation von Scoop, das Profil ist nicht selbst getestet.

## Verbindungen

- [[Eine Junction gibt einem lokalen Ordner einen zweiten Namen]] – die Technik hinter `current`
- [[Das Init-Skript von Starship enthält den festen Pfad des Programms]] – dieselbe Falle mit einem festgeschriebenen Pfad

## Quellen

- Scoop-Wiki: [The 'Current' Version Alias](https://github.com/ScoopInstaller/Scoop/wiki/The-%27Current%27-Version-Alias)
- Scoop-Wiki: [Global Installs](https://github.com/ScoopInstaller/Scoop/wiki/Global-Installs)
