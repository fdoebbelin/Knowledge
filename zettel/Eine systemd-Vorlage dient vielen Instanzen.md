---
id: 202611291851
title: Eine systemd-Vorlage dient vielen Instanzen
type: zettel
tags:
  - linux/systemd
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/systemd-User-Timer für git fetch.md
---

Braucht man denselben Dienst mehrmals mit einem kleinen Unterschied, schreibt man eine **Vorlage** statt vieler Unit-Dateien. Ihr Name trägt ein `@` vor der Endung: `aufgabe@.service`. Eine Instanz entsteht, wenn man hinter das `@` einen Namen setzt: `aufgabe@eins.service`.

In der Vorlage stehen für diesen Instanznamen Platzhalter:

| Platzhalter | Inhalt |
|---|---|
| `%i` | der Instanzname, wie er im Unit-Namen steht (maskiert) |
| `%I` | derselbe Name mit aufgehobener Maskierung |
| `%f` | der Name als Pfad: Maskierung aufgehoben und ein `/` davor |

## Pfade als Instanzname

Zeichen wie der Schrägstrich dürfen nicht einfach in einem Unit-Namen stehen. `systemd-escape` maskiert sie, für Pfade mit `--path`:

```bash
systemd-escape --path /home/anna/projekte/beispiel
# → home-anna-projekte-beispiel
```

So kann der Instanzname ein Verzeichnis benennen, an dem der Dienst arbeiten soll: mit `WorkingDirectory=%f`. Die Pfad-Maskierung **entfernt führende Schrägstriche**. `%I` ergäbe deshalb `home/anna/projekte/beispiel` ohne `/` am Anfang. Pfade in Units müssen aber absolut sein. Dafür ist `%f` da.

Auch Timer lassen sich als Vorlage schreiben: `aufgabe@eins.timer` startet ohne weitere Angabe `aufgabe@eins.service`.

## Verbindungen

- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – ein Beispiel mit einer Instanz je Repository
- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – ein anderer Weg zu eigenen Diensten

## Quellen

- systemd-Handbuch: [systemd.unit](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html)
- systemd-Handbuch: [systemd-escape](https://www.freedesktop.org/software/systemd/man/latest/systemd-escape.html)
- systemd-Handbuch: [systemd.timer](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
