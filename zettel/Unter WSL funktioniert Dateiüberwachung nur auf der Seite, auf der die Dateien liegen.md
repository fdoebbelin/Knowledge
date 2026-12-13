---
id: 202612130907
title: Unter WSL funktioniert Dateiüberwachung nur auf der Seite, auf der die Dateien liegen
type: zettel
tags:
  - windows/wsl
created: 2026-12-13
---

Viele Programme warten darauf, dass sich Dateien ändern: Editoren, Notizprogramme, Entwicklungsserver mit automatischem Neuladen. Sie fragen nicht ständig nach, sondern lassen sich vom Betriebssystem benachrichtigen. Zwischen Windows und WSL 2 reicht diese Benachrichtigung nicht über die Grenze.

Entscheidend ist, wo die Dateien liegen und wo das **überwachende** Programm läuft. Von welcher Seite die Änderung kommt, spielt keine Rolle:

| Dateien liegen | Überwachung aus | Ergebnis |
|---|---|---|
| auf `C:` | Windows | funktioniert, auch bei Änderungen aus WSL |
| im Linux-Dateisystem | WSL | funktioniert, auch bei Änderungen von Windows |
| im Linux-Dateisystem | Windows, über `\\wsl.localhost\…` | Fehler `EISDIR` |
| auf `C:` | WSL, über `/mnt/c` | startet, meldet aber nichts |

Der letzte Fall ist der tückischste, weil keine Fehlermeldung erscheint. Das Programm läuft und bemerkt einfach keine Änderung.

## Was daraus folgt

Lesen und Schreiben klappt über die Grenze in beide Richtungen, Überwachen nicht. Ein Programm, das auf Änderungen reagieren soll, gehört deshalb auf dieselbe Seite wie seine Dateien. Manche Werkzeuge können ersatzweise in festen Abständen nachsehen (*polling*). Das funktioniert überall, kostet aber Rechenzeit.

Getestet im Dezember 2026 mit WSL 2.7.11: unter Windows mit `fs.watch` aus Node 22, unter Linux mit inotify. Andere Programme können eigene Wege gehen und sich anders verhalten.

## Verbindungen

- [[Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen]] – derselbe Rat, begründet mit der Geschwindigkeit
- [[virtiofs reicht ein Host-Verzeichnis ohne Netzwerk in die VM]] – eine andere Art, Dateien über die Grenze einer virtuellen Maschine zu reichen
- [[cargo tauri dev lädt auch ein Frontend ohne Bundler von selbst neu]] – ein Entwicklungsserver, der auf geänderte Dateien wartet

## Quellen

- WSL-Projekt: [Issue 4739](https://github.com/microsoft/WSL/issues/4739), offen seit 2019 – Änderungen von Windows-Programmen lösen unter `/mnt/c` keine Benachrichtigung aus
