---
id: 202612241256
title: In Laravel holt old() mit Standardwert entfernte Formularzeilen zurück
type: zettel
tags:
  - php/laravel
created: 2026-12-24
---

Scheitert die Validierung, zeigt Laravel das Formular erneut. `old('feld', $standard)` füllt es dann mit den zuletzt gesendeten Werten, sonst mit dem Standardwert, etwa den Werten aus der Datenbank.

Bei Listen im Formular, also Zeilen, die man hinzufügen und entfernen kann, führt das zu einem stillen Fehler. Entfernt jemand alle Einträge einer Liste, sendet der Browser das Feld gar nicht. `old('features', $gespeichert)` findet keinen alten Wert und nimmt den Standardwert. Nach dem Fehler stehen die entfernten Einträge wieder im Formular, und wer das übersieht, speichert sie beim nächsten Absenden erneut.

## Abhilfe

Unterscheiden, ob überhaupt alte Eingaben vorliegen:

```blade
@php
    $features = collect(session()->hasOldInput() ? old('features', []) : $feature_ids);
@endphp
```

Nach einem Validierungsfehler gilt dann nur, was gesendet wurde, und eine fehlende Liste bleibt leer. Beim ersten Aufruf gilt der gespeicherte Stand.

Erprobt im Dezember 2026 in einer Laravel-13-Anwendung mit einem Feature-Test: Eigenschaften entfernen und einen ungültigen Preis senden. Ohne die Abhilfe erschienen die entfernten Eigenschaften wieder, mit ihr nicht mehr.

## Verbindungen

- [[Laravel kürzt Eingaben und macht leere Felder zu null, bevor der Controller sie sieht]] – noch eine stille Abweichung bei Formularen
- [[Laravel]] – Strukturzettel zu diesem Thema

## Quellen

- Laravel-Dokumentation: [Validation, Repopulating Forms](https://laravel.com/docs/validation#repopulating-forms)
