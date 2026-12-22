---
id: 202612221209
title: Eine 302-Umleitung lässt sich zurücknehmen, eine 301 merkt sich der Browser
type: zettel
tags:
  - web/grundlagen
created: 2026-12-22
---

Zieht eine Website um, leitet der alte Server auf die neue Adresse um. Der Statuscode sagt, wie das gemeint ist:

- **301 (Moved Permanently):** Die Adresse hat sich dauerhaft geändert. Browser dürfen sich die Antwort merken, auch wenn der Server nichts zur Speicherdauer sagt. Beim nächsten Mal fragen sie den alten Server dann womöglich gar nicht mehr.
- **302 (Found):** Das Ziel gilt nur vorläufig. Ohne ausdrückliche Angabe speichert der Browser die Antwort nicht und fragt jedes Mal neu.

Den Unterschied merkt man erst bei einem Fehler. Eine falsche 302 korrigiert man auf dem Server, und sie ist weg. Eine falsche 301 bleibt in den Browsern derer hängen, die sie schon gesehen haben, und dort kommt man nicht heran.

Beim Umzug beginnt man deshalb mit 302 und wechselt zu 301, wenn alles eine Weile läuft. Für öffentliche Seiten lohnt sich der Wechsel, weil Suchmaschinen die neue Adresse dann als die richtige übernehmen. Bei einer internen Anwendung kann es bei 302 bleiben.

In einer `.htaccess` für Apache, hier mit allen Adressen auf die neue Startseite:

```apache
RewriteEngine On
RewriteRule !^\.well-known/ https://neu.example/? [R=302,L]
```

Die Ausnahme für `/.well-known/` hält den Pfad frei, über den Let's Encrypt die alte Domain prüft. Ohne sie kann das Erneuern des Zertifikats scheitern. Das `?` am Ende entfernt angehängte Parameter.

So prüft man eine Umleitung, ohne dass ein Browser-Cache mitspielt:

```bash
curl -sS -o /dev/null -w '%{http_code} -> %{redirect_url}\n' http://alt.example/
```

## Verbindungen

- [[Beim Einrichten einer Web-App kommt der öffentliche Ordner zuletzt]] – der Schritt davor: die neue Installation aufbauen
- [[Je weniger umkehrbar eine Aktion ist, desto eher braucht ein Agent eine Freigabe]] – auch hier entscheidet, ob man es zurücknehmen kann
- [[Web und Browser]] – Strukturzettel zu diesem Thema

## Quellen

- RFC 9110, HTTP Semantics: [Abschnitt 15.4](https://www.rfc-editor.org/rfc/rfc9110.html#section-15.4)
- Die `.htaccess`-Regel war im Dezember 2026 bei einem Umzug im Einsatz
