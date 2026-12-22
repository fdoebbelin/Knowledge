---
id: 202612221427
title: Eine Schriftart muss dort installiert sein, wo das Terminal läuft
type: zettel
tags:
  - shell/terminal
  - windows/wsl
created: 2026-12-22
---

Buchstaben zeichnet nicht die Shell, sondern das **Terminalprogramm**. Shell und Prompt geben nur Zeichen aus. Eine Schriftart muss deshalb auf dem System installiert sein, auf dem das Terminalprogramm läuft, und dort als Schriftart eingestellt werden.

Der Unterschied fällt auf, sobald beide auf verschiedenen Systemen laufen:

| Umgebung | Terminal läuft | Schrift installieren |
|---|---|---|
| WSL in Windows Terminal | unter Windows | unter Windows |
| Container, etwa Toolbx | auf dem Host | auf dem Host |
| SSH-Sitzung | auf dem eigenen Rechner | auf dem eigenen Rechner |

Zeigt der Prompt in WSL leere Kästchen statt Symbolen, hilft eine Installation in der Linux-Distribution also nicht. Dort braucht man die Schrift nur für Linux-Programme mit eigenem Fenster.

## Installieren unter Linux

Für den eigenen Benutzer genügt ein Ordner unter `~/.local/share/fonts`, ohne root. Auf Fedora Atomic überlebt er jedes Systemupdate, weil er im Home liegt.

```bash
fc-cache -f
fc-list : family | grep -i "nerd font"
```

Der zweite Befehl zeigt, ob die Schrift angekommen ist.

## Verbindungen

- [[Nerd Fonts gibt es mit drei Symbolbreiten]] – die Schriften, bei denen die Frage meist auftaucht
- [[Terminfo-Einträge lassen sich ohne Root-Rechte installieren]] – der umgekehrte Fall: Diese Beschreibung braucht die Seite, auf der die Programme laufen
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – was ein Container vom Host sieht

## Quellen

- Microsoft: [Cascadia Code](https://learn.microsoft.com/windows/terminal/cascadia-code)
