---
id: 202612132147
title: Eine Schriftgröße in Punkt ist um ein Drittel größer als dieselbe Zahl in Pixel
type: zettel
tags:
  - shell
created: 2026-12-13
---

Dieselbe Zahl als Schriftgröße sieht in zwei Programmen verschieden groß aus, wenn das eine in **Punkt** und das andere in **Pixel** rechnet.

Ein Punkt ist 1/72 Zoll. Am Bildschirm rechnet man üblicherweise mit 96 Pixeln je Zoll. Daraus folgt:

```text
Pixel = Punkt × 96 / 72 = Punkt × 4/3
```

| Punkt | Pixel |
|---|---|
| 9 | 12 |
| 12 | 16 |
| 14 | 18,67 |

Dasselbe Verhältnis gilt in CSS zwischen `pt` und `px`.

## Ein Beispiel

Das Terminalprogramm foot liest die Angabe `size` in Punkt, Rio dagegen in Pixeln. Wer von foot mit 14 zu Rio wechselt und dort wieder 14 einträgt, bekommt eine deutlich kleinere Schrift. Mit `18.67` waren die Zeichen in beiden Programmen gleich breit, gemessen an der Zahl der Spalten in gleich großen Fenstern.

Die 96 sind eine Vereinbarung, keine Eigenschaft des Bildschirms. Rechnet ein Programm stattdessen mit der tatsächlichen Pixeldichte, passt der Faktor nicht. Im Zweifel misst man nach.

Voraussetzung für den Vergleich ist dieselbe Schriftart. Ist die eingestellte nicht installiert, nimmt das Programm eine andere.

## Verbindungen

- [[Terminfo-Einträge lassen sich ohne Root-Rechte installieren]] – was beim Wechsel des Terminalprogramms außerdem fehlen kann

## Quellen

- W3C: [CSS Values and Units, Absolute Lengths](https://www.w3.org/TR/css-values-4/#absolute-lengths)
- Handbuchseite `foot.ini(5)`, Abschnitt zu `font`
- Eigene Messung, Dezember 2026
