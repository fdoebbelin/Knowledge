---
id: 202612221356
title: Ein lokales Flatpak-Repo trennt das Bauen vom Installieren
type: zettel
tags:
  - linux/flatpak
created: 2026-12-22
---

`flatpak-builder` gibt es selbst als Flatpak, `org.flatpak.Builder`. Auf einem image-basierten System muss man dafür nichts ins Basisimage legen. Mit `--repo` schreibt der Builder das Ergebnis in ein Repository, einen gewöhnlichen Ordner. Installiert wird danach in eigenen Schritten:

```nu
flatpak run org.flatpak.Builder --force-clean --repo=repo build-dir org.example.App.yml
flatpak remote-add --user --no-gpg-verify --if-not-exists lokal $"($env.PWD)/repo"
flatpak install --user lokal org.example.App
```

Nach einem neuen Bau in dasselbe Repository genügt `flatpak update --user org.example.App`. Das ist derselbe Weg, den die App später bei anderen nimmt: Quelle einrichten, installieren, aktualisieren. Fehler dabei fallen so schon auf dem eigenen Rechner auf.

## Der kurze Weg

`--install --user` baut und installiert in einem Zug, auch aus dem Flatpak heraus. Für einen schnellen Versuch reicht das. Als Quelle trägt Flatpak dann aber den Cache des Builders ein (`.flatpak-builder/cache`). Im Test lief die App ohne diesen Ordner weiter, `flatpak update` fand sie in ihrer Quelle jedoch nicht mehr.

`--user` wirkt nur zusammen mit `--install`. Allein angegeben, baut der Builder ohne Fehler und installiert nichts.

## Grenze

`--no-gpg-verify` schaltet die Prüfung der Signatur ab. Für ein Repository auf dem eigenen Rechner ist das vertretbar, für die Verteilung an andere signiert man es.

Getestet mit Flatpak 1.18.1 und flatpak-builder 1.4.12 auf Fedora Sway Atomic 44, mit einer winzigen Test-App.

## Verbindungen

- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – warum die App überhaupt im Flatpak-SDK entsteht
- [[Die Rust-Erweiterung der Flatpak-SDK muss zur Freedesktop-Basis passen]] – was der Builder für Rust zusätzlich braucht
- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – wohin `--user` die Quelle einträgt

## Quellen

- Eigener Test, 2026-12-22
