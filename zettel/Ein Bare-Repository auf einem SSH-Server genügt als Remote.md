---
id: 202611291538
title: Ein Bare-Repository auf einem SSH-Server genügt als Remote
type: zettel
tags:
  - git
  - ssh
created: 2026-11-29
herkunft:
  - 02-Tech/Git/Mit Git auf dem Server verbinden.md
  - 02-Tech/Git/Git-Workflow Atlassian Git Tutorial.md
  - 02-Tech/Git/Standardbranch auf main.md
---

Für ein gemeinsames Repository braucht es keinen Hosting-Dienst. Ein Server mit SSH-Zugang und installiertem Git reicht. Dort liegt ein **Bare-Repository**: nur die Git-Daten, ohne Arbeitsverzeichnis. Niemand bearbeitet darin Dateien, es nimmt Commits an und gibt sie weiter. Üblich ist die Endung `.git`.

Auf dem Server anlegen, vom eigenen Rechner aus:

```bash
ssh nutzer@server.example.com git init --bare -b main /srv/git/projekt.git
```

Im lokalen Projekt als Remote eintragen und zum ersten Mal pushen:

```bash
git remote add origin nutzer@server.example.com:/srv/git/projekt.git
git push -u origin main
```

Andere holen sich das Projekt mit `git clone` und derselben Adresse. Git nennt das Remote dann von selbst `origin`.

Auf einem gemieteten Webspace gehört das Repository **außerhalb** jedes Ordners, den der Webserver ausliefert. Sonst lassen sich seine Dateien, und damit der ganze Inhalt, über HTTP herunterladen.

## Standardbranch

`-b main` legt den Namen des ersten Branches für dieses eine Repository fest. Für alle künftigen `git init` auf einem Rechner gilt eine Einstellung:

```bash
git config --global init.defaultBranch main
```

## Verbindungen

- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – kürzt die Adresse des Remotes ab
- [[Ein Upstream-Branch erspart bei Push und Pull die Zielangabe]] – was `-u` beim ersten Push bewirkt
- [[gh repo create bringt ein lokales Repository zu GitHub]] – derselbe Zweck mit GitHub statt eigenem Server
- [[Ein Bare-Repository kann Force-Push und Löschen verbieten]] – der Schutz, den sonst der Hosting-Dienst bietet
- [[Jedes Gerät bekommt einen eigenen SSH-Schlüssel]] – wenn mehrere Rechner auf dasselbe Remote zugreifen

## Quellen

- [[Atlassian – Git-Workflows im Vergleich]]
- Git-Dokumentation: [git init](https://git-scm.com/docs/git-init)
