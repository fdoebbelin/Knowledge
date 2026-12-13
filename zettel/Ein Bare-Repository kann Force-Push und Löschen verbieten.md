---
id: 202612130948
title: Ein Bare-Repository kann Force-Push und Löschen verbieten
type: zettel
tags:
  - git
created: 2026-12-13
---

Hosting-Dienste schützen wichtige Branches über ihre Weboberfläche. Ein Bare-Repository auf dem eigenen Server kann das auch, mit zwei Einstellungen **im Repository auf dem Server**:

```bash
git -C projekt.git config receive.denyNonFastForwards true
git -C projekt.git config receive.denyDeletes true
```

Danach lehnt der Server ab, was vorhandene Commits aus einem Branch entfernen würde, auch bei `git push --force`:

```text
remote: error: denying non-fast-forward refs/heads/main (you should pull first)
```

Ebenso das Löschen eines Branches:

```text
! [remote rejected] main (deletion prohibited)
```

Das lohnt besonders, wenn mehrere Rechner oder ein Coding-Agent in dasselbe Repository pushen. Eine Regel in der Projektanleitung kann übersehen werden, die Sperre auf dem Server nicht.

Die Einstellungen gelten für alle Branches des Repositorys. Wer wirklich einmal umschreiben muss, schaltet sie auf dem Server vorübergehend ab.

Sie ersetzen kein Backup. Wer Zugriff auf die Dateien des Servers hat, kann das Repository weiterhin löschen.

Geprüft mit Git 2.56 an einem lokalen Bare-Repository.

## Verbindungen

- [[Ein Bare-Repository auf einem SSH-Server genügt als Remote]] – wie man ein solches Repository anlegt
- [[Wer gepushte Commits umschreibt, muss den Push erzwingen]] – was hier gesperrt wird
- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – der Grundsatz hinter der Sperre

## Quellen

- Git-Dokumentation: [receive.denyNonFastForwards und receive.denyDeletes](https://git-scm.com/docs/git-config#Documentation/git-config.txt-receivedenyDeletes)
