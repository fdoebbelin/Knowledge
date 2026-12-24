---
id: 202612241252
title: Bei Strato sind die PHP-Programme in usr-bin CGI-Binaries
type: zettel
tags:
  - php
  - web/hosting
created: 2026-12-24
---

Auf dem Webspace von Strato findet man über SSH mehrere PHP-Programme unter `/usr/bin/php*`. Sie sind für den Webserver gebaut (CGI), nicht für die Kommandozeile. Sie kennen die Option `-r` nicht, geben stattdessen ihre Hilfe aus und **warten dann auf Eingaben von stdin**. Ein Aufruf wie `ssh host 'php -r …'` kommt deshalb nie zurück.

Die Kommandozeilen-Fassung liegt je Version unter `/opt/RZphp<version>/bin/php-cli`, für PHP 8.5 also:

```bash
ssh strato 'exec </dev/null; /opt/RZphp85/bin/php-cli -v'
```

Mit diesem Programm startet man auch `artisan` oder `vendor/bin/phpunit`. Ebenso sollte es mit einer selbst abgelegten `composer.phar` gehen; das ist nicht ausprobiert. Sie gehört in einen Ordner, der aus dem Web nicht erreichbar ist.

Der Webserver kann außerdem eine andere PHP-Version nutzen als die Kommandozeile. Die Version der Website stellt man im Kundenmenü ein. Beide Versionen getrennt prüfen.

Beobachtet im Dezember 2026: `/usr/bin/php` hing bis zur Zeitgrenze von 120 Sekunden, `/opt/RZphp85/bin/php-cli` lief, und die Testsuite einer Laravel-Anwendung ging damit durch.

## Verbindungen

- [[Composer richtet sich nach der PHP-Version, mit der es läuft]] – warum beide Versionen zusammenpassen müssen
- [[Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze]] – so fällt ein wartendes Programm sofort auf, statt die Sitzung zu blockieren
- [[Beim Einrichten einer Web-App kommt der öffentliche Ordner zuletzt]] – was man beim ersten Hochladen auf einen gemieteten Webspace noch beachtet
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- Eigene Installation auf einem Strato-Webspace, 2026-12-16
