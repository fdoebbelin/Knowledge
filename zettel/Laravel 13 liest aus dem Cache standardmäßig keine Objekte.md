---
id: 202612270743
title: Laravel 13 liest aus dem Cache standardmäßig keine Objekte
type: zettel
tags:
  - php/laravel
created: 2026-12-27
---

In den Cache von Laravel kann man vieles legen, auch PHP-Objekte. In einem neuen Projekt mit Laravel 13 bekommt man sie aber nicht zurück. In `config/cache.php` steht:

```php
'serializable_classes' => false,
```

Damit stellt Laravel aus dem Cache keine Klassen wieder her. Der Grund ist Sicherheit: Wer den `APP_KEY` kennt, könnte sonst präparierte Objekte einschleusen, die beim Wiederherstellen Code auslösen. PHP liefert in solchen Fällen einen Platzhalter vom Typ `__PHP_Incomplete_Class`.

Zwei Wege:

- **Einfache Daten ablegen.** Das Objekt in ein Array umwandeln und nach dem Lesen neu aufbauen, etwa mit eigenen Methoden `toArray()` und `fromArray()`. Das ist meist die bessere Wahl, weil der Cache dann auch eine Umbenennung der Klasse übersteht.
- **Einzelne Klassen erlauben.** Statt `false` eine Liste der Klassen eintragen, die wirklich gebraucht werden.

Die Vorgabe ist an der Konfigurationsdatei von Laravel 13 geprüft. Das Verhalten selbst wurde nicht nachgestellt, die Liste erlaubter Klassen auch nicht.

## Verbindungen

- [[Laravel-Tests teilen den Cache mit der Entwicklungsumgebung]] – eine weitere Überraschung mit dem Cache
- [[serde lässt unbekannte Felder beim Einlesen stillschweigend weg]] – auch dort kommt nach dem Speichern nicht alles so zurück wie erwartet

## Quellen

- Laravel: [config/cache.php im Projektgerüst](https://github.com/laravel/laravel/blob/13.x/config/cache.php)
