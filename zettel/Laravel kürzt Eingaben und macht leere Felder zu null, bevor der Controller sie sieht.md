---
id: 202612241257
title: Laravel kürzt Eingaben und macht leere Felder zu null, bevor der Controller sie sieht
type: zettel
tags:
  - php/laravel
created: 2026-12-24
---

Zwei Middlewares, die Laravel für jede Web-Anfrage einsetzt, verändern Formularwerte:

- **`TrimStrings`** entfernt Leerzeichen am Anfang und Ende.
- **`ConvertEmptyStringsToNull`** macht aus einer leeren Zeichenkette `null`.

Meist ist das erwünscht. Zum Problem wird es, wenn ein Wert mit Leerzeichen oder der leere Wert selbst eine Bedeutung hat. Ein Beispiel: Ein Filter hat einen Eintrag, dessen Wert mit einem Leerzeichen endet, und einen Eintrag mit leerem Wert. Nach der Middleware findet der Controller keinen passenden Eintrag mehr, und der Filter fällt **ohne Fehlermeldung** auf „alle“ zurück.

Auffällig wird das besonders, wenn man alte Anwendungen migriert: Laravel 5.1 hatte diese Middlewares noch nicht, sie kamen mit 5.4.

## Abhilfe

Einzelne Anfragen ausnehmen. Ab Laravel 11 geschieht das in `bootstrap/app.php`. Eine Closure bekommt die Anfrage und gibt `true` zurück, wenn die Middleware sie überspringen soll:

```php
->withMiddleware(function (Middleware $middleware) {
    $filter = fn (Request $request) => $request->is('set_contacts_scope');
    $middleware->trimStrings(except: [$filter]);
    $middleware->convertEmptyStringsToNull(except: [$filter]);
})
```

Erprobt im Dezember 2026 in der migrierten Anwendung (Laravel 13): Ein Charakterisierungstest zeigte, dass der Filter mit Leerzeichen am Ende und der leere Filter auf „alle“ sprangen. Mit der Ausnahme filtern beide wieder richtig.

## Verbindungen

- [[In Laravel holt old() mit Standardwert entfernte Formularzeilen zurück]] – noch eine stille Abweichung bei Formularen
- [[Vor einer Migration den Code auf dem Server mit dem Git-Stand vergleichen]] – auch dieser Unterschied fällt erst beim Umzug einer alten Anwendung auf
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- Laravel-Dokumentation: [Requests, Input Trimming and Normalization](https://laravel.com/docs/requests#input-trimming-and-normalization)
- Laravel 5.4: [Release Notes, Request Sanitization Middleware](https://laravel.com/docs/5.4/releases)
