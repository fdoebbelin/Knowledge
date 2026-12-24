---
id: 202612241255
title: Ein per http geladenes Skript legt eine https-Seite lahm
type: zettel
tags:
  - web/grundlagen
created: 2026-12-24
---

Lädt eine Seite, die über https kommt, ein Skript über http, blockiert der Browser das Skript („Mixed Content“). Ein Angreifer im Netz könnte es unterwegs verändern und hätte damit die ganze Seite in der Hand. Dasselbe gilt für Stylesheets, Schriften, iframes und Anfragen mit `fetch()`. Einfache Bilder stuft der Browser dagegen auf https hoch und lädt sie, wenn das geht.

## Wie es sich zeigt

Eine ältere Anwendung lud jQuery über `http://code.jquery.com/…`. Über http lief alles. Über https fehlte jQuery, und das eigene Skript, das darauf aufbaut, brach beim ersten `$()` ab. Sichtbar war nur, dass sich die Zeilen einer Tabelle nicht mehr anklicken ließen. Eine Fehlermeldung gab es nur in der Browser-Konsole.

Typisch ist das, wenn eine alte Seite nachträglich ein Zertifikat bekommt oder der Hoster auf https umleitet.

## Was hilft

- Fremde Bibliotheken über https laden oder selbst ausliefern (heute meist mit dem Build-Werkzeug gebündelt).
- Vor dem Umschalten auf https die Konsole auf „Mixed Content“ prüfen.
- Kann man die alte Seite nicht ändern, muss sie bis zur Ablösung über http laufen. Ist sie zusätzlich über https erreichbar, wechseln manche Browser von selbst dorthin (HTTPS-First). Im beobachteten Fall wurde das Zertifikat deshalb bis zur Umstellung entfernt.

Beobachtet im Dezember 2026 an einer Laravel-5.1-Anwendung: Über https waren die Zeilen nicht klickbar, über http schon.

## Verbindungen

- [[Ein script-Tag mit src ignoriert seinen Inhalt]] – wie Skripte in die Seite kommen
- [[Eine 302-Umleitung lässt sich zurücknehmen, eine 301 merkt sich der Browser]] – die Umleitung auf https erst setzen, wenn alles über https lädt
- [[Vor einer Migration den Code auf dem Server mit dem Git-Stand vergleichen]] – im selben Altbestand gefunden

## Quellen

- MDN: [Mixed content](https://developer.mozilla.org/en-US/docs/Web/Security/Mixed_content)
