---
id: 202612241618
title: Composer richtet sich nach der PHP-Version, mit der es läuft
type: zettel
tags:
  - php
created: 2026-12-24
---

Composer wählt Pakete passend zur PHP-Version aus. Maßgeblich ist dabei die Version, **mit der Composer selbst gestartet wurde**, nicht die der Website. Auf gemietetem Webspace sind das oft zwei verschiedene.

Dann installiert Composer Pakete, die im Web nicht laufen. Composer legt dafür eine Prüfung an, die beim Laden der Pakete die laufende PHP-Version kontrolliert. Passt sie nicht, bricht die Seite mit einer Meldung ab.

## Beides angleichen

1. Composer ausdrücklich mit der PHP-Version der Website starten:

   ```bash
   /pfad/zu/php8.4 composer.phar install
   ```

2. Die Zielversion in der `composer.json` festhalten, wenn an verschiedenen Orten gearbeitet wird:

   ```json
   "config": { "platform": { "php": "8.4.0" } }
   ```

Composer tut damit so, als liefe es unter dieser Version. Geprüft wird dann aber nicht mehr, ob sie auch wirklich vorhanden ist. Die Dokumentation rät deshalb, auf dem Zielsystem zusätzlich zu prüfen:

```bash
composer check-platform-reqs
```

Die Angabe ist genau gemeint: Mit `"8.4"` fallen Pakete weg, die mindestens 8.4.1 verlangen.

Geprüft an der Dokumentation, nicht ausprobiert.

## Verbindungen

- [[Bei Strato sind die PHP-Programme in usr-bin CGI-Binaries]] – ein Anbieter, bei dem man das richtige PHP erst suchen muss
- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – dieselbe Regel in einem anderen Umfeld
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- Composer-Dokumentation: [Config, platform](https://getcomposer.org/doc/06-config.md#platform)
- Composer-Dokumentation: [Platform check](https://getcomposer.org/doc/07-runtime.md#platform-check)
