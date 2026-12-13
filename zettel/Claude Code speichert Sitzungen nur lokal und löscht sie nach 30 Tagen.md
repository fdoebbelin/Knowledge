---
id: 202612130954
title: Claude Code speichert Sitzungen nur lokal und löscht sie nach 30 Tagen
type: zettel
tags:
  - ki/agenten
created: 2026-12-13
---

Claude Code schreibt jede Sitzung als Textdatei auf den Rechner, auf dem sie läuft:

```text
~/.claude/projects/<projekt>/<sitzung>.jsonl
```

`<projekt>` ist der Pfad des Arbeitsverzeichnisses, wobei alle Zeichen außer Buchstaben und Ziffern durch `-` ersetzt sind. Daraus folgt zweierlei:

- **Dem Ordner zugeordnet.** `claude --continue` öffnet die letzte Sitzung des aktuellen Verzeichnisses. `claude --resume` zeigt zuerst die Sitzungen des aktuellen Projekts, mit Strg+A alle auf diesem Rechner.
- **An den Rechner gebunden.** Eine Synchronisation zwischen Rechnern beschreibt die Dokumentation nicht. Auf dem zweiten Rechner beginnt man mit einer neuen Sitzung.

## Nach 30 Tagen weg

Alte Sitzungsdateien räumt Claude Code von selbst auf, in der Voreinstellung nach 30 Tagen. Die Frist steht in der `~/.claude/settings.json`:

```json
{ "cleanupPeriodDays": 90 }
```

Der kleinste erlaubte Wert ist 1. Was man länger braucht, etwa Entscheidungen und Lösungswege, gehört rechtzeitig in eine eigene Datei. `/export` schreibt den Verlauf zum Lesen heraus, fortsetzen lässt er sich daraus nicht.

## Wege zwischen Rechnern

- **Remote Control** steuert eine laufende Sitzung von einem anderen Gerät aus. Der ursprüngliche Rechner muss dafür eingeschaltet bleiben und der Prozess weiterlaufen.
- **`claude --teleport`** holt eine Sitzung aus der Cloud ins Terminal. Der umgekehrte Weg, eine lokale Sitzung in die Cloud zu schieben, geht von der Kommandozeile aus nicht. Die Desktop-App bietet dafür im Menü der Sitzung „Continue in cloud“ an.

Stand der Dokumentation: Dezember 2026. Die Fristen und Wege sind nachgelesen, nicht ausprobiert.

## Verbindungen

- [[Eine Übergabedatei im Repository ersetzt beim Rechnerwechsel den Chatverlauf]] – der Ausweg ohne Synchronisation
- [[AGENTS.md ist das Projektgedächtnis eines Coding-Agenten]] – was dauerhaft gelten soll, steht dort
- [[Das Kontextfenster begrenzt ein Gespräch, das Nutzungslimit die Zeit]] – eine andere Grenze einer Sitzung

## Quellen

- Dokumentation von Claude Code: [Sessions](https://code.claude.com/docs/en/sessions), [The .claude directory](https://code.claude.com/docs/en/claude-directory), [Remote Control](https://code.claude.com/docs/en/remote-control), [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web)
