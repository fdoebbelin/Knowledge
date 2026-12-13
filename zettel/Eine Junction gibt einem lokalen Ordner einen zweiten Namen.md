---
id: 202612130909
title: Eine Junction gibt einem lokalen Ordner einen zweiten Namen
type: zettel
tags:
  - windows/dateisystem
created: 2026-12-13
---

Eine **Junction** ist unter Windows ein Verweis von einem Ordner auf einen anderen. Programme sehen sie wie einen normalen Ordner, die Dateien gibt es aber nur einmal:

```powershell
cmd /c mklink /J "C:\Vaults\ProjektA" "C:\Projekte\ProjektA\docs"
```

`mklink` ist ein Befehl der alten Eingabeaufforderung, deshalb das vorangestellte `cmd /c`. Zuerst kommt der neue Name, dann das Ziel.

## Wozu das gut ist

Manche Programme leiten eine Bezeichnung aus dem Ordnernamen ab. Heißen die Ordner in allen Projekten gleich, etwa `docs`, sind die Einträge nicht zu unterscheiden. Über Junctions bekommt jeder Ordner einen eigenen Namen, ohne dass sich im Projekt etwas ändert. Ob das jeweilige Programm den Namen der Junction oder den des Ziels anzeigt, probiert man vorher aus.

## Grenzen

- **Nur lokale Laufwerke.** Das Ziel darf auf einem anderen Laufwerk desselben Rechners liegen, aber nicht auf einer Netzwerkfreigabe. Auch Ordner in WSL zählen dazu: Mit einem Ziel unter `\\wsl.localhost\…` bricht `mklink /J` ab, weil lokale Volumes erforderlich sind.
- **Nur Ordner**, keine einzelnen Dateien.

## Entfernen

```powershell
cmd /c rmdir "C:\Vaults\ProjektA"
```

`rmdir` ohne weitere Schalter entfernt nur den Verweis, das Ziel bleibt erhalten. Ausprobiert unter Windows 11.

## Verbindungen

- [[Versionsverzeichnis und Symlink machen Updates umkehrbar]] – derselbe Gedanke unter Linux: ein fester Name, der auf wechselnde Ziele zeigt
- [[Auf Fedora Atomic ist das Verzeichnis home ein Symlink]] – ein Verweis, den das System selbst anlegt
- [[Unter WSL funktioniert Dateiüberwachung nur auf der Seite, auf der die Dateien liegen]] – warum ein Verweis nach WSL auch sonst wenig helfen würde

## Quellen

- Microsoft Learn: [Hard links and junctions](https://learn.microsoft.com/en-us/windows/win32/fileio/hard-links-and-junctions)
