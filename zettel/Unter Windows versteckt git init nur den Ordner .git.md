---
id: 202612271230
title: Unter Windows versteckt git init nur den Ordner .git
type: zettel
tags:
  - git
  - windows
created: 2026-12-27
---

Unter Linux gilt alles als versteckt, dessen Name mit einem Punkt beginnt. Das ist nur eine Verabredung: `ls` und Dateimanager blenden solche Namen aus, bis man `ls -a` sagt. `.git`, `.gitignore` und `.vscode` verschwinden dort gleichermaßen.

Windows kennt diese Verabredung nicht. Der Explorer blendet aus, was das **Dateiattribut** „versteckt“ trägt, gleich wie der Name lautet. Git für Windows setzt dieses Attribut selbst, und zwar nach `core.hideDotFiles`:

| Wert | versteckt |
|---|---|
| `dotGitOnly` (Vorgabe) | nur den Ordner `.git` |
| `true` | jede Datei und jeden Ordner mit Punkt am Anfang, den Git anlegt |
| `false` | nichts |

Deshalb sieht man im Explorer `.gitignore` und `.gitattributes`, aber nicht `.git`. Ein von Hand angelegter Ordner wie `.vscode` bleibt immer sichtbar, denn Git hat ihn nicht angelegt.

Die Einstellung wirkt nur beim **Anlegen**. Ein schon vorhandenes `.git` blendet man mit `attrib -h .git` ein.

Getestet mit Git 2.56 unter Windows 11: `git init` versteckte nur `.git`. Mit `core.hideDotFiles=true` versteckte `git clone` auch eine Datei `.foo` aus dem Repository, mit `false` blieb `.git` sichtbar.

## Verbindungen

- [[Zeilenenden legt man mit .gitattributes für alle fest]] – ein anderer Unterschied zwischen Git unter Windows und Linux
- [[Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen]] – Windows und Linux auf demselben Rechner

## Quellen

- Git-Dokumentation: [git-config](https://git-scm.com/docs/git-config), Eintrag `core.hideDotFiles`
- Eigener Test, 2026-12-27
