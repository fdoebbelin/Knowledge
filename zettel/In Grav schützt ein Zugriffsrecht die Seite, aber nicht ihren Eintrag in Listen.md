---
id: 202612271233
title: In Grav schützt ein Zugriffsrecht die Seite, aber nicht ihren Eintrag in Listen
type: zettel
tags:
  - web/hosting
created: 2026-12-27
---

Im CMS Grav macht das Login-Plugin eine Seite mit einer Angabe im Frontmatter privat:

```yaml
access:
  site.login: true
```

Wer nicht angemeldet ist und die Seite aufruft, landet auf der Anmeldung. Das gilt aber nur für den **Aufruf der Seite selbst**. Wo die Seite sonst auftaucht, bleibt sie zunächst sichtbar:

- **Menü:** Die Seite steht weiter darin, bis man im Login-Plugin `dynamic_page_visibility: true` setzt und auf der Seite `login: visibility_requires_access: true`. Erst dann hängt ihre Sichtbarkeit am Zugriffsrecht.
- **Eigene Übersichten:** Eine Blogliste, die im Template aus einer Collection entsteht, zeigte in der Beobachtung weiter Titel und Anriss. Hier muss das Template selbst filtern, etwa nach `user.authenticated` oder nach dem Seitentyp.
- **Sitemap:** Das Sitemap-Plugin lässt geschützte Seiten mit `ignore_protected: true` schon von sich aus weg. Weitere Pfade schließt `ignores` aus.
- **Feed:** In der Beschreibung des Feed-Plugins steht dazu nichts. Den Feed nach dem Einrichten ohne Anmeldung aufrufen und nachsehen.

```twig
{% set sichtbar = user.authenticated
    ? page.children.published
    : page.children.published.ofType('public') %}
```

Hier entscheidet das Seitentemplate: Gäste sehen nur Seiten vom Typ `public`.

Login- und Sitemap-Plugin sind an ihrer Beschreibung geprüft (2026-12-27). Der Twig-Filter stammt aus einer Anleitung und ist nicht ausprobiert.

## Verbindungen

- [[Ein post-receive-Hook hält einen Ordner auf dem Stand eines Branches]] – wie neue Seiten auf den Server kommen
- [[Beim Einrichten einer Web-App kommt der öffentliche Ordner zuletzt]] – auch dort die Frage, was zu früh sichtbar wird

## Quellen

- Grav: [Login-Plugin](https://github.com/getgrav/grav-plugin-login), Abschnitte „Usage“ und „Dynamic Page Visibility“; [Sitemap-Plugin](https://github.com/getgrav/grav-plugin-sitemap); [Collections](https://learn.getgrav.org/17/content/collections)
