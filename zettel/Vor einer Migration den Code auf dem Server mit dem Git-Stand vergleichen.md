---
id: 202612241302
title: Vor einer Migration den Code auf dem Server mit dem Git-Stand vergleichen
type: zettel
tags:
  - git
  - web/hosting
created: 2026-12-24
---

Bei alten Webanwendungen ist das Repository oft nicht der Stand, der wirklich läuft. Jemand hat auf dem Server direkt eine Datei geändert, oder ein Entwurf wurde committet, aber nie hochgeladen. Wer nur vom Git-Stand aus migriert, verliert die einen Änderungen und veröffentlicht die anderen.

## Was ein Vergleich zutage brachte

- In der gebauten CSS auf dem Server waren Farben geändert und zwölf Regeln dazugekommen. Diese Änderungen standen nie in der Quelle (LESS) und nie im Git. Die neue Fassung zeigte deshalb falsche Farben.
- Im Git lag eine neue Startseite, die nie veröffentlicht worden war. Live stand noch die alte.
- Im Webordner lag ein vergessenes Werkzeug mit Datenbankzugriff, ein HTTP-Tunnel eines Datenbank-Clients.

## Vorgehen

1. Den Live-Code ohne Abhängigkeiten, Laufzeitdaten und Zugangsdaten holen, nur lesend:
   ```bash
   rsync -a --exclude vendor --exclude storage --exclude .env server:app/ ./live/
   ```
2. Mit dem Tag des alten Stands vergleichen: `git diff --no-index <checkout-des-tags> ./live`.
3. Gebaute Dateien nicht als Text vergleichen. Ein Minifier kürzt zum Beispiel `#FF9966` zu `#f96`. Werte vorher vereinheitlichen oder gezielt die Regeln herausziehen:
   ```bash
   tr -d '\n ' < app.css | grep -oE '\.label-[0-9]+\{background-color:#[0-9A-Fa-f]{3,6};?\}'
   ```
4. Über jede Abweichung entscheiden: übernehmen, verwerfen oder, bei Sicherheitslücken, auf dem Server entfernen.

Erprobt im Dezember 2026 an einer Laravel-Anwendung vor der Umstellung auf eine neue Version. Die Farbabweichung fiel erst in der Testinstallation auf, die beiden anderen Funde erst durch den Vergleich.

## Verbindungen

- [[Ein per http geladenes Skript legt eine https-Seite lahm]] – im selben Altbestand gefunden
- [[git status fragt das Remote nicht]] – auch Git zeigt nur, was es kennt; den Stand anderswo muss man selbst holen
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- Eigene Migration einer Webanwendung, 2026-12-16
