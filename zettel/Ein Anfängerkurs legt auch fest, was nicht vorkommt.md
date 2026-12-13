---
id: 202612131307
title: Ein Anfängerkurs legt auch fest, was nicht vorkommt
type: zettel
tags:
  - programmieren/didaktik
created: 2026-12-13
---

Für viele Dinge kennt eine Programmiersprache mehrere Schreibweisen. Wer sie schon beherrscht, wechselt zwischen ihnen, ohne es zu merken. Für Anfänger ist jede zusätzliche Form ein neues Rätsel: Ist `anzahl++` etwas anderes als `anzahl = anzahl + 1`?

Ein Kurs ohne Vorkenntnisse braucht deshalb neben der Liste der Inhalte eine zweite: was bewusst nicht vorkommt. Für einen kurzen JavaScript-Einstieg kann sie so aussehen:

| Kommt vor | Kommt nicht vor |
|---|---|
| `let`, `const` | `var` |
| `function name() { … }` | Pfeilfunktionen |
| `===` | `==` |
| `for … of` | klassisches `for`, `.map`, `.filter` |
| `anzahl = anzahl + 1` | `++` |

Die Liste bindet vor allem die Person, die unterrichtet. Sie gilt auch für Zusatzaufgaben, Musterlösungen und Beispiele, die nebenbei an der Tafel entstehen.

## Was die Liste aufdeckt

Schreibt man die Unterlagen streng danach, zeigen sich Lücken im Konzept: ein Element, das im Sprachumfang steht und nirgends benutzt wird, oder eine Übung, die etwas braucht, das nicht erlaubt ist. Dann muss man sich entscheiden, entweder die Liste zu erweitern oder die Übung zu ändern.

Zur Liste gehört das passende Kursziel. Reicht die Zeit nicht für den Stoff, hilft kein schnelleres Tempo, sondern ein ehrlicheres Ziel samt der Angabe, was danach noch nicht geht.

Das ist eine Überlegung aus der Kursplanung. Ob Lernende damit besser vorankommen, ist hier nicht belegt.

## Verbindungen

- [[Parsons-Puzzles üben den Programmaufbau ohne die Hürde der Syntax]] – ein anderer Weg, die Syntax klein zu halten
- [[Abstraktion lernt man, indem man konkreten Code schrittweise verallgemeinert]] – die kürzere Schreibweise kommt später dazu
- [[return liefert einen Wert, console.log zeigt ihn nur an]] – ein Unterschied, für den die gewonnene Zeit gebraucht wird
- [[Programmieren lernen]] – Strukturzettel zu diesem Thema

## Quellen

- Eigene Kursentwicklung, November 2026
