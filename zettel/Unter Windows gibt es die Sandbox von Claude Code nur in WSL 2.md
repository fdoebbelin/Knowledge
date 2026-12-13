---
id: 202612130908
title: Unter Windows gibt es die Sandbox von Claude Code nur in WSL 2
type: zettel
tags:
  - ki/agenten
  - ki/sicherheit
  - windows/wsl
created: 2026-12-13
---

Claude Code kann Shell-Befehle in einer **Sandbox** ausführen, die den Zugriff auf Dateien und Netzwerk einschränkt. Ob es sie gibt, hängt davon ab, wo das Programm läuft:

| Umgebung | Sandbox |
|---|---|
| macOS, Linux | ja |
| Windows mit WSL 2 | ja |
| Windows mit WSL 1 | nein |
| Windows ohne WSL | nein |

Claude Code selbst läuft auch direkt unter Windows. Dort bleibt als Schutz, welche Befehle man erlaubt und welche nachgefragt werden.

## Einordnen

Ab Werk ist die Sandbox ausgeschaltet, man schaltet sie mit `/sandbox` ein. Sie erfasst nur Shell-Befehle und was diese starten. Liest oder ändert Claude Code Dateien mit den eingebauten Werkzeugen Read, Edit und Write, schränkt die Sandbox das nicht ein.

Die Dokumentation bezeichnet die Sandbox ausdrücklich nicht als Sicherheitsgrenze. Sie verringert den Schaden durch Versehen, ersetzt aber keine Vorsicht bei fremdem Code.

Wegen der Sandbox nach WSL zu wechseln hat außerdem einen Preis: Die Projekte sollten dann auch dort liegen. Wer sonst mit Windows-Programmen arbeitet, handelt sich damit die Nachteile der Grenze zwischen beiden Dateisystemen ein.

Stand der Dokumentation: Dezember 2026. Solche Einschränkungen können sich mit jeder Version ändern.

## Verbindungen

- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – der Grundsatz dahinter
- [[additionalDirectories gibt Claude Code nur Dateizugriff]] – eine andere Stelle, an der man den Zugriff steuert
- [[Toolbx ist keine Sandbox]] – auch dort täuscht der Eindruck von Abschirmung
- [[Projektdateien gehören auf die Seite, auf der die Werkzeuge laufen]] – der Preis eines Wechsels nach WSL

## Quellen

- Claude Code: [Setup](https://code.claude.com/docs/en/setup) und [Sandboxing](https://code.claude.com/docs/en/sandboxing)
