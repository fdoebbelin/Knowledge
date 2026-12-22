---
id: 202611281435
title: gh repo clone richtet bei Forks ein upstream-Remote ein
type: zettel
tags:
  - git/github
created: 2026-11-28
herkunft: 02-Tech/Git/Arbeitsblatt-GitHub-CLI-gh.md
---

`gh repo clone` klont ein GitHub-Repository und kennt dabei Zusammenhänge, die `git clone` allein nicht auswertet. Ist das Repository ein **Fork**, trägt `gh` zusätzlich zu `origin` das Ursprungs-Repository als Remote `upstream` ein. Außerdem setzt es das Ursprungs-Repository als Standard-Repository für `gh`.

```bash
gh repo clone KONTO/projekt
gh repo clone KONTO/projekt zielordner
```

Mit `--upstream-remote-name` bekommt das zweite Remote einen anderen Namen, `--no-upstream` unterdrückt es.

## Welches Repository gh meint

Weil das Original als Standard gesetzt ist, beziehen sich viele Befehle in diesem Klon auf das **Original**, nicht auf den eigenen Fork: Pull Requests, Issues, Releases und Actions. Für einen Pull Request ist das praktisch. Wer am Fork selbst etwas ändern will, bekommt dagegen womöglich einen Fehler wie HTTP 403, weil ihm am Original die Rechte fehlen.

```bash
gh repo set-default --view         # worauf gh gerade zeigt
gh repo set-default KONTO/projekt  # auf den eigenen Fork umstellen
```

## Kurzform und Protokoll

Es genügt die Form `KONTO/REPO`. Fehlt auch das Konto, nimmt `gh` das eigene. Ob dabei über HTTPS oder SSH geklont wird, bestimmt die Einstellung `git_protocol`:

```bash
gh config get git_protocol
gh config set git_protocol https
```

Gibt man dagegen eine vollständige Adresse an, gilt deren Protokoll. `git remote -v` zeigt das Ergebnis: Adressen mit `https://` laufen über HTTPS, Adressen der Form `git@github.com:…` über SSH. Weitere Optionen für Git stehen hinter `--`, etwa `-- --depth=1`.

## Verbindungen

- [[gh liefert Git das Token für HTTPS]] – die Anmeldung, wenn über HTTPS geklont wird
- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – wozu das zweite Remote dient
- [[gh repo create bringt ein lokales Repository zu GitHub]] – der umgekehrte Weg, vom Rechner zu GitHub
- [[In einem Fork sind GitHub Actions zunächst ausgeschaltet]] – ein Fall, in dem das Ziel von `gh` zählt
- [[Git und Dateiablage]] – Strukturzettel zu diesem Thema

## Quellen

- GitHub-CLI-Handbuch: [gh repo clone](https://cli.github.com/manual/gh_repo_clone)
- GitHub-CLI-Handbuch: [gh repo set-default](https://cli.github.com/manual/gh_repo_set-default)
