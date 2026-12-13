---
id: 202612131308
title: return liefert einen Wert, console.log zeigt ihn nur an
type: zettel
tags:
  - programmieren
  - programmieren/didaktik
created: 2026-12-13
---

Solange man nur in die Konsole schaut, sehen diese beiden Funktionen gleich aus:

```js
function zeigeDoppelt(x) {
  console.log(x * 2);
}

function doppelt(x) {
  return x * 2;
}
```

Der Unterschied zeigt sich erst, wenn man mit dem Ergebnis weiterrechnet:

```js
const a = zeigeDoppelt(4);   // schreibt 8 in die Konsole
const b = doppelt(4);        // schreibt nichts

a        // undefined
a + 1    // NaN
b + 1    // 9
```

`console.log` schreibt etwas auf den Bildschirm und gibt dem Programm nichts zurück. Eine Funktion ohne `return` liefert in JavaScript `undefined`. Als Merksatz: `console.log` ist Reden, `return` ist Abliefern.

Die Verwechslung fällt am Anfang nicht auf, weil die Konsole die einzige Rückmeldung ist. Sie taucht später als unerklärliches `undefined` wieder auf. In Python ist es mit `print` und `None` dasselbe.

## Was die Konsole verrät

| Anzeige | Vermutung |
|---|---|
| gar nichts | Die Funktion wurde nie aufgerufen. |
| `undefined` | Dort steht kein Wert, oft fehlt ein `return`. |
| rote Meldung | Erste Zeile lesen, Zeilennummer merken. |

Eine Funktion aufzuschreiben heißt noch nicht, sie zu benutzen. Deshalb ist „nie aufgerufen“ bei Anfängern der erste Verdacht.

Geprüft mit Node.js: die Werte von `a`, `a + 1` und `b + 1`.

## Verbindungen

- [[Ein Bug ist ein technischer Fehler und ein falsches Bild im Kopf zugleich]] – hier ist das falsche Bild, dass Anzeigen und Zurückgeben dasselbe sind
- [[Eine Tracing-Aufgabe verlangt eine eigene Vorhersage vor der Lösung]] – mit einer Vorhersage für `a + 1` wird der Unterschied sichtbar
- [[Ein Anfängerkurs legt auch fest, was nicht vorkommt]] – schafft Zeit für solche Unterschiede
- [[Programmieren lernen]] – Strukturzettel zu diesem Thema

## Quellen

- MDN: [return](https://developer.mozilla.org/de/docs/Web/JavaScript/Reference/Statements/return)
