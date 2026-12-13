---
id: 202612130952
title: Ein eigener Branch trennt die eigene Arbeit vom fremden Stand
type: zettel
tags:
  - git
created: 2026-12-13
---

Manchmal arbeitet man in einem Repository, das jemand anderes weiterentwickelt, etwa mit Kursunterlagen oder einer Vorlage. Man darf nicht pushen, will aber eigene Änderungen behalten und trotzdem neue Fassungen bekommen. Dafür genügt ein einziger Klon mit zwei Branches:

| Branch | Inhalt | Regel |
| --- | --- | --- |
| `main` | Stand des Originals | nie selbst committen |
| `meine-arbeit` | eigene Änderungen | hier arbeiten, nie pushen |

```bash
git clone https://github.com/ORIGINAL/projekt.git
cd projekt
git switch -c meine-arbeit
```

Neue Fassungen holt man in den Spiegel und führt sie mit der eigenen Arbeit zusammen:

```bash
git fetch origin main:main
git merge main
```

Weil `main` unberührt bleibt, lässt sich jederzeit zeigen, was von wem stammt:

```bash
git log --oneline --no-merges origin/main..meine-arbeit   # nur eigene Commits
git log --oneline meine-arbeit..origin/main               # noch nicht übernommene Neuerungen
```

## Versehentlich auf main committet

Die Commits zuerst in den eigenen Branch holen, dann `main` auf den Stand des Originals zurücksetzen. So geht nichts verloren, und `reset --hard` ist nicht nötig:

```bash
git switch meine-arbeit
git merge main
git branch -f main origin/main
```

## Grenzen

- **Kein Backup.** Der eigene Branch existiert nur auf diesem Rechner. Wer mehr braucht, ergänzt später ein eigenes Remote.
- **Konflikte bleiben möglich**, sobald beide Seiten dieselbe Datei ändern. Vorlagen kopiert man deshalb besser und füllt die Kopie aus.

## Verbindungen

- [[git fetch kann einen Branch aktualisieren, ohne dorthin zu wechseln]] – der Befehl, der den Spiegel nachzieht
- [[git merge-tree zeigt Konflikte, bevor man zusammenführt]] – vorher wissen, was auf einen zukommt
- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – dasselbe Ziel mit eigenem Repository auf GitHub
- [[Ein Git-Workflow legt fest, wie ein Team Änderungen zusammenführt]] – wenn mehrere in dasselbe Repository schreiben

## Quellen

- Eigene Praxis, Oktober 2026
