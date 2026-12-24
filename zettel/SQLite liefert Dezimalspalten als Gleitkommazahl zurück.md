---
id: 202612241300
title: SQLite liefert Dezimalspalten als Gleitkommazahl zurück
type: zettel
tags:
  - datenbank/sqlite
  - php/laravel
created: 2026-12-24
---

MySQL speichert eine Spalte `DECIMAL(8,2)` als feste Dezimalzahl und gibt sie mit genau zwei Nachkommastellen zurück: `28.90`. SQLite kennt diesen Typ nicht. Eine Spalte, deren Typ `DECIMAL` heißt, bekommt nur die Affinität `NUMERIC`: SQLite legt den Wert als Zahl ab, auch wenn die Zeichenkette `'28.90'` eingefügt wurde. Zurück kommt die Gleitkommazahl `28.9`, eine glatte Zahl wie `10` sogar als Ganzzahl.

## Was daraus folgt

- Eine Anwendung, die Preise ohne eigene Formatierung ausgibt, zeigt nach dem Wechsel von MySQL zu SQLite „28.9 €“ statt „28.90 €“. Eine Fehlermeldung gibt es nicht.
- SQLite prüft auch die Angabe `(8,2)` nicht. Ein Wert mit drei Nachkommastellen oder über 999 999,99 wird gespeichert, wie er kommt. Grenzen muss die Anwendung selbst prüfen, in Laravel etwa mit `'price' => 'required|numeric|decimal:0,2|max:999999.99'`.

## Abhilfe in Laravel

Ein Cast im Modell formatiert den Wert beim Lesen wieder mit zwei Nachkommastellen:

```php
protected function casts(): array
{
    return ['price' => 'decimal:2'];
}
```

Nachgestellt mit Python und SQLite 3.55: In eine Spalte `decimal(8,2)` eingefügt wurden `'28.90'`, `28.90`, `10` und `'1234567.891'`. Zurück kamen `28.9` (`real`), `28.9` (`real`), `10` (`integer`) und `1234567.891` (`real`). Den Cast hat ein Test in einer Laravel-Anwendung bestätigt.

## Verbindungen

- [[SQLite vor Version 3.32 erlaubt höchstens 999 Platzhalter je Abfrage]] – noch ein Unterschied, der beim Wechsel zu SQLite auffällt
- [[SQLite]] – Strukturzettel zu diesem Thema

## Quellen

- SQLite-Dokumentation: [Datatypes In SQLite, Type Affinity](https://www.sqlite.org/datatype3.html)
- Laravel-Dokumentation: [Eloquent, Attribute Casting](https://laravel.com/docs/eloquent-mutators#attribute-casting)
