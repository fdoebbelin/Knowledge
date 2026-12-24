---
id: 202612241259
title: PHPStan „Result is incomplete“ heißt meist zu wenig Speicher
type: zettel
tags:
  - php
created: 2026-12-24
---

PHPStan, ein Werkzeug zur statischen Analyse von PHP-Code, bricht manchmal mit dieser Meldung ab:

```text
Result is incomplete because of severe errors.
```

Das klingt nach Fehlern im Code. Häufig hat aber nur die Analyse ihr Speicherlimit erreicht. Ohne eigene Angabe gilt das `memory_limit` aus der PHP-Konfiguration, und das ist für große Projekte oft zu knapp.

## Abhilfe

Mehr Speicher geben, im selben Format wie in `php.ini`:

```bash
vendor/bin/phpstan analyse --memory-limit=1G
```

Dauerhaft lässt sich das in einem Composer-Skript oder in der CI festlegen. Erst danach die eigentlichen Meldungen lesen: Sie sind das Ergebnis, die Meldung „incomplete“ nicht.

Beobachtet im Dezember 2026 an einer Laravel-13-Anwendung mit Larastan: Ohne Option kam „Result is incomplete“, mit `--memory-limit=1G` ein vollständiges Ergebnis mit fünf bekannten Typmeldungen. Die PHPStan-Dokumentation beschreibt die Option, nennt diese Meldung aber nicht als Folge von Speichermangel.

## Verbindungen

- [[Laravel-Tests teilen den Cache mit der Entwicklungsumgebung]] – noch ein Fehlschlag, dessen Ursache außerhalb des Codes liegt
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- PHPStan-Dokumentation: [Command Line Usage, `--memory-limit`](https://phpstan.org/user-guide/command-line-usage)
