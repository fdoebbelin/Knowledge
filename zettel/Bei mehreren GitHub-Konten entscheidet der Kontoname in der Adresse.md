---
id: 202612130953
title: Bei mehreren GitHub-Konten entscheidet der Kontoname in der Adresse
type: zettel
tags:
  - git/github
created: 2026-12-13
---

Der Git Credential Manager kann mehrere GitHub-Konten auf einem Rechner verwalten. Sobald ein zweites hinterlegt ist, weiß er bei einer Adresse wie `https://github.com/…` aber nicht mehr, welches gemeint ist, und fragt nach. Wo niemand antworten kann, etwa in Skripten oder bei einem Coding-Agenten, bricht Git ab:

```text
fatal: Cannot prompt because user interactivity has been disabled.
```

Das trifft auch Repositorys, die vorher jahrelang ohne Rückfrage funktioniert haben.

## Zwei Einstellungen

**Standardkonto** für alle Repositorys ohne eigene Angabe:

```bash
git config --global credential.https://github.com.username KONTO-A
```

**Ausnahme** für ein einzelnes Repository: den Kontonamen in die Adresse schreiben.

```bash
git remote set-url origin https://KONTO-B@github.com/KONTO-B/projekt.git
```

Die Angabe in der Adresse hat Vorrang vor dem Standardkonto. Sie enthält nur den Namen, kein Passwort oder Token. Das Token bleibt im Credential Manager.

Welche Konten hinterlegt sind, zeigt:

```bash
git credential-manager github list
```

Zum zweiten Konto gehört oft auch eine andere Mailadresse in den Commits. Sie wird im betreffenden Repository ohne `--global` gesetzt: `git config user.email …`

Geprüft unter Windows mit zwei Konten. Dass die Adresse Vorrang hat, sagt die Dokumentation nicht ausdrücklich. Es zeigte sich im Test mit `git credential fill` (Git 2.56).

## Verbindungen

- [[Das Konto in gh ist unabhängig vom Konto im Browser]] – der Fall, dass Git sich über die GitHub CLI anmeldet
- [[GitHub nimmt für Git-Zugriffe kein Kontopasswort an]] – was der Credential Manager stattdessen speichert
- [[gh liefert Git das Token für HTTPS]] – die Alternative zum Credential Manager

## Quellen

- Dokumentation des Git Credential Managers: [Multiple users](https://github.com/git-ecosystem/git-credential-manager/blob/main/docs/multiple-users.md)
