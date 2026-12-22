---
id: 202612221218
title: In p5.js 2 misst textWidth Leerzeichen am Rand nicht mit
type: zettel
tags:
  - javascript/p5
created: 2026-12-22
---

Wer in p5.js Textteile nebeneinander setzt, etwa in verschiedenen Farben, misst mit `textWidth()` die Breite des ersten Teils und zeichnet den zweiten daneben. In p5.js 2 kleben die Teile dann aneinander, denn `textWidth` misst nur noch den **sichtbaren** Text. Leerzeichen am Anfang und Ende zählen nicht, ein einzelnes Leerzeichen hat die Breite 0.

Den Platz, den der Text wirklich einnimmt, liefert die Funktion `fontWidth()`. Gemessen mit `textSize(20)` und serifenloser Schrift, in Pixel:

| Text | `textWidth` in 1.11 | `textWidth` in 2.4 | `fontWidth` in 2.4 |
|---|---|---|---|
| `" "` | 5,56 | 0 | 5,56 |
| `"a"` | 11,12 | 12,00 | 11,12 |
| `"a "` | 16,68 | 12,00 | 16,68 |
| `"a b"` | 27,80 | 27,68 | 27,80 |

`fontWidth` in Version 2 entspricht also `textWidth` aus Version 1. Geschützte Leerzeichen helfen nicht, auch sie messen mit `textWidth` 0.

```javascript
let x = 20;
for (const teil of ["d = ", "a ", "+ b"]) {
  text(teil, x, 50);
  x += fontWidth(teil);   // in p5.js 1: textWidth(teil)
}
```

Merkregel: `fontWidth` zum **Aneinanderreihen**, `textWidth` für einen Rahmen, der eng um den Text liegt.

Gemessen mit p5.js 1.11.13 und 2.4.0 in Chromium (2026-12-22).

## Verbindungen

- [[p5.js ist Processing für den Browser]] – worum es bei der Bibliothek geht
- [[Ein p5.js-Sketch besteht aus setup, das einmal läuft, und draw, das jedes Bild läuft]] – wo solche Zeichenbefehle stehen
- [[Eine Schriftgröße in Punkt ist um ein Drittel größer als dieselbe Zahl in Pixel]] – eine andere Überraschung beim Messen von Schrift
- [[Web und Browser]] – Strukturzettel zu diesem Thema

## Quellen

- Eigene Messung, 2026-12-22
