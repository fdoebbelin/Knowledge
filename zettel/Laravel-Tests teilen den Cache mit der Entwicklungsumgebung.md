---
id: 202612241258
title: Laravel-Tests teilen den Cache mit der Entwicklungsumgebung
type: zettel
tags:
  - php/laravel
created: 2026-12-24
---

Laravel-Tests laufen im selben Projektordner wie die Entwicklungsumgebung. Legt `phpunit.xml` keinen eigenen Cache fest, teilen sie sich den Cache mit ihr. Beim Datei-Cache liegt er in `storage/framework/cache`, und alles, was dort steht, sehen auch die Tests.

## Wie es sich zeigt

Vor dem Testlauf hatte jemand von Hand mehrere fehlerhafte Logins probiert. Der RateLimiter zählt Fehlversuche im Cache. Im Testlauf waren die erlaubten Versuche schon aufgebraucht, und zwei Login-Tests scheiterten mit „Too many login attempts“. Ohne die Probe-Logins liefen sie durch.

## Abhilfe

- In `phpunit.xml` einen eigenen Cache für Tests festlegen: `<env name="CACHE_STORE" value="array"/>`. Er lebt nur im Speicher eines Tests. Neue Laravel-Projekte haben das schon.
- Für einen einmaligen Lauf genügt ein eigener Speicherort: `LARAVEL_STORAGE_PATH=/tmp/… php artisan test`.

## Ebenso: Umgebungswerte ohne `.env`

Fehlt auf einem Rechner die `.env`, etwa auf einem Server, auf dem nur getestet wird, gelten die Standardwerte aus `config/`. Bei einer deutschsprachigen Anwendung kamen die Validierungsmeldungen dann auf Englisch, und Tests auf den Meldungstext scheiterten. Was Tests voraussetzen, gehört deshalb in `phpunit.xml`, zum Beispiel `<env name="APP_LOCALE" value="de"/>`.

Erprobt im Dezember 2026 an einer Laravel-13-Anwendung: Mit eigenem Speicherort liefen alle Tests durch, mit `APP_LOCALE` in `phpunit.xml` auch ohne `.env` auf einem fremden Server.

## Verbindungen

- [[PHPStan „Result is incomplete“ heißt meist zu wenig Speicher]] – noch ein Prüfwerkzeug, dessen Meldung in die Irre führt
- [[Eine gültige Konfiguration kann trotzdem falsche Werte enthalten]] – auch hier läuft alles, nur mit den falschen Werten
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- Laravel-Dokumentation: [Testing, Environment](https://laravel.com/docs/testing#environment)
