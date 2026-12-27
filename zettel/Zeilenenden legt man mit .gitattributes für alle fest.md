---
id: 202612241613
title: Zeilenenden legt man mit .gitattributes für alle fest
type: zettel
tags:
  - git
created: 2026-12-24
---

Windows beendet Textzeilen mit CRLF, Linux mit LF. Arbeiten beide an einem Repository, erscheint eine Datei schnell als vollständig geändert, obwohl nur die Zeilenenden abweichen.

Die Einstellung `core.autocrlf` löst das nicht verlässlich, denn sie gilt nur für **einen Rechner**. Eine Datei `.gitattributes` liegt dagegen im Repository und gilt für alle:

```gitattributes
* text=auto eol=lf
*.bat text eol=crlf
*.png binary
```

Damit steht überall LF, im Repository wie im Arbeitsverzeichnis. Ausnahmen sind Windows-Skripte. `binary` nimmt Dateien aus, die Git nicht anfassen soll.

Im Test setzte sich `.gitattributes` auch gegen `core.autocrlf=true` durch: Der Klon enthielt LF. Ohne die Datei machte dieselbe Einstellung daraus CRLF.

## Vorhandene Dateien angleichen

Was schon mit CRLF gespeichert ist, ändert sich nicht von selbst. Einmalig hilft:

```bash
git add --renormalize .
git commit -m "Zeilenenden auf LF vereinheitlichen"
```

Der Commit sieht groß aus. `git diff --cached --ignore-space-at-eol` zeigt vorher, dass sich sonst nichts ändert. Die Dateien im eigenen Arbeitsverzeichnis behalten ihr CRLF, bis Git sie neu schreibt.

## Nachsehen

```bash
git ls-files --eol
```

```text
i/lf    w/crlf  attr/text=auto eol=lf   notiz.md
```

`i/` steht für das Repository (Index), `w/` für das Arbeitsverzeichnis.

## Geändert, aber ohne Unterschied

Meldet `git status` geänderte Dateien, während `git diff` nichts anzeigt, stecken oft Zeilenenden dahinter. Auch ein grafisches Vergleichsprogramm über `git difftool` öffnet sich dann nicht. Beobachtet wurde das unter Windows mit `core.autocrlf=true` bei 14 Dateien. Nach `.gitattributes` und `git add --renormalize .` waren die Meldungen weg, und der Commit enthielt nur die neue `.gitattributes`.

Getestet unter Linux in Wegwerf-Repositories, nicht unter Windows. Der letzte Abschnitt ist eine Beobachtung aus einer Sitzung im November 2026.

## Verbindungen

- [[Obsidian schreibt seine Einstellungsdateien ohne Zeilenumbruch am Ende]] – ein anderer Unterschied, den man im Text nicht sieht
- [[Ein Obsidian-Vault in Git teilt Einstellungen, aber nicht den Fensterzustand]] – ein Repository, an dem oft Windows und Linux beteiligt sind
- [[Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen]] – Windows und Linux auf demselben Rechner
- [[Unter Windows versteckt git init nur den Ordner .git]] – noch ein Unterschied zwischen Git unter Windows und Linux

## Quellen

- Git-Dokumentation: [gitattributes](https://git-scm.com/docs/gitattributes)
- Eigener Test, 2026-12-24
