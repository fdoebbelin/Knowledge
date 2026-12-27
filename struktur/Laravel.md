---
id: 202612241303
title: Laravel
type: struktur
tags:
  - php/laravel
created: 2026-12-24
---

Laravel ist ein PHP-Framework für Webanwendungen. Vieles erledigt es von selbst, etwa das Aufbereiten von Formulareingaben. Genau dort entstehen Fehler, die keine Meldung erzeugen. Der Lesepfad geht von solchen Fallen bei Formularen über Tests und Analyse zum Umzug einer alten Anwendung auf eine neue Version und einen gemieteten Server.

## Formulare

- [[Laravel kürzt Eingaben und macht leere Felder zu null, bevor der Controller sie sieht]] – zwei Middlewares, die Werte verändern, bevor der eigene Code sie sieht
- [[In Laravel holt old() mit Standardwert entfernte Formularzeilen zurück]] – warum nach einem Validierungsfehler gelöschte Listeneinträge wieder auftauchen

## Cache

- [[Laravel 13 liest aus dem Cache standardmäßig keine Objekte]] – warum man besser Arrays ablegt

## Testen und Prüfen

- [[Laravel-Tests teilen den Cache mit der Entwicklungsumgebung]] – Tests, die nur scheitern, weil vorher jemand von Hand probiert hat
- [[PHPStan „Result is incomplete“ heißt meist zu wenig Speicher]] – eine Meldung, die nach Codefehlern klingt

## Eine alte Anwendung ablösen

- [[Vor einer Migration den Code auf dem Server mit dem Git-Stand vergleichen]] – was live läuft, steht nicht unbedingt im Repository
- [[Ein per http geladenes Skript legt eine https-Seite lahm]] – warum eine alte Seite nach dem Umstieg auf https nicht mehr reagiert
- [[SQLite liefert Dezimalspalten als Gleitkommazahl zurück]] – was sich beim Wechsel von MySQL zu SQLite an Preisen ändert
- [[SQLite vor Version 3.32 erlaubt höchstens 999 Platzhalter je Abfrage]] – warum ein Import erst auf dem Server scheitert

## Auf dem Webspace

- [[Beim Einrichten einer Web-App kommt der öffentliche Ordner zuletzt]] – die Reihenfolge, bei der nichts Halbfertiges sichtbar wird
- [[Bei Strato sind die PHP-Programme in usr-bin CGI-Binaries]] – welches PHP auf der Kommandozeile funktioniert
- [[Composer richtet sich nach der PHP-Version, mit der es läuft]] – damit die installierten Pakete auch im Web laufen
- [[Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze]] – damit ein wartendes Programm die Sitzung nicht blockiert
