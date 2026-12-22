---
id: 202612221210
title: Beim Einrichten einer Web-App kommt der öffentliche Ordner zuletzt
type: zettel
tags:
  - web/grundlagen
  - sicherheit
created: 2026-12-22
---

Viele Web-Frameworks trennen den Code von dem Ordner, den der Webserver ausliefert. Bei Laravel heißt er `public/`. Nur er soll von außen erreichbar sein, Konfiguration, Zugangsdaten und Datenbank liegen eine Ebene höher.

Beim ersten Hochladen ist man leicht zu früh öffentlich: Zeigt eine Domain oder eine vergessene Subdomain schon auf den Zielordner, sieht jeder die halbfertige Installation, vielleicht sogar ohne HTTPS. Diese Reihenfolge verhindert das:

1. **Alles außer `public/` hochladen.** Ohne den öffentlichen Ordner gibt es nichts auszuliefern.
2. **Wartungsmodus einschalten**, bei Laravel mit `php artisan down`.
3. **Erst jetzt `public/` nachreichen.** Jeder Aufruf der App liefert ab da 503.
4. **Domain, Zertifikat und die Umleitung auf HTTPS einrichten.** Die 503-Seite ist dabei nützlich: Erscheint sie, zeigt die Domain auf den richtigen Ordner.
5. **Prüfen, dass Vertrauliches nicht abrufbar ist**, dann freischalten.

```bash
git archive HEAD -- . ':!public' | ssh server 'tar x -C app'
curl -s -o /dev/null -w '%{http_code}\n' https://neu.example/.env    # darf nicht 200 sein
```

Der Wartungsmodus schützt nur, was durch die App läuft. Fertige Dateien in `public/`, etwa Bilder und Stylesheets, liefert der Webserver auch dann aus.

Bei manchen Anbietern sind Zertifikat, erzwungenes HTTPS und das Ziel der Domain drei getrennte Einstellungen. Ein gültiges Zertifikat beweist also nicht, dass die Domain schon auf die App zeigt.

Erprobt im Dezember 2026 mit Laravel 13 auf einem gemieteten Webspace.

## Verbindungen

- [[Eine 302-Umleitung lässt sich zurücknehmen, eine 301 merkt sich der Browser]] – danach die alte Adresse auf die neue zeigen lassen
- [[SQLite im WAL-Modus gehört nicht auf ein Netzlaufwerk]] – was man auf gemietetem Speicher vor dem Start noch prüft
- [[Web und Browser]] – Strukturzettel zu diesem Thema

## Quellen

- Laravel-Dokumentation: [Maintenance Mode](https://laravel.com/docs/configuration#maintenance-mode)
- Eigene Installation, 2026-12-21
