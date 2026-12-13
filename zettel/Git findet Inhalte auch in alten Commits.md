---
id: 202612130945
title: Git findet Inhalte auch in alten Commits
type: zettel
tags:
  - git
created: 2026-12-13
---

`git grep` durchsucht den aktuellen Stand. Ob ein Text **jemals** im Repository stand, beantwortet `git log` mit einer dieser Optionen:

| Option | findet Commits, … |
| --- | --- |
| `-S 'text'` | in denen sich die Anzahl der Vorkommen ändert, also wo der Text dazukam oder verschwand |
| `-G 'muster'` | in deren geänderten Zeilen das Muster vorkommt (regulärer Ausdruck) |
| `--find-object=<prüfsumme>` | die genau diese Fassung einer Datei einführen oder entfernen |

```bash
git log --all --oneline -S 'port = 80'
git log --all --oneline -G 'port = [0-9]+'
```

Der Unterschied zeigt sich, wenn nur etwas an die Zeile angehängt wird: Aus `port = 80` wird `port = 80 # Web`. `-G` meldet diesen Commit, `-S` nicht, denn der Text kommt weiterhin genau einmal vor.

**`--all` nicht vergessen.** Ohne diesen Schalter sucht Git nur in der Historie des aktuellen Branches.

## Wofür das gut ist

- **Zugangsdaten suchen**, bevor ein Repository öffentlich wird. Nach dem Löschen einer Datei ist der aktuelle Stand sauber, die Historie nicht. Mit `--format=%h` gibt der Befehl nur Commits aus und nicht den gefundenen Wert.
- **Verlorenes wiederfinden:** Den Commit suchen, in dem ein Text verschwand, und die Fassung davor lesen: `git show <commit>~1:<datei>`
- **Eine Kopie einordnen:** Für eine Datei außerhalb des Repositorys mit `git hash-object` die Prüfsumme bilden und mit `--find-object` nachsehen, ob es diese Fassung schon einmal gab. Bei abweichenden Zeilenenden stimmt die Prüfsumme nicht überein.

Geprüft mit Git 2.56.

## Verbindungen

- [[Eine gelöschte Datei bleibt in der Git-Historie]] – der Grund, warum die Suche etwas findet
- [[Ein gepushtes Geheimnis muss man austauschen]] – was nach einem Fund zu tun ist
- [[Ein Geheimnis-Check sucht nach echten Werten statt nach Wörtern]] – wonach man sucht
- [[Git speichert gleichen Inhalt nur einmal]] – was die Prüfsumme bei `--find-object` bezeichnet

## Quellen

- Git-Dokumentation: [git log, -S, -G und --find-object](https://git-scm.com/docs/git-log)
