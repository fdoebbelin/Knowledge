---
id: 202612221215
title: Ein Skript prüft vor dem Ersetzen die Zahl der Treffer
type: zettel
tags:
  - shell
  - programmieren
created: 2026-12-22
---

Suchen und Ersetzen per Skript scheitert meist still. Kommt der gesuchte Text nicht vor, bleibt die Datei unverändert und niemand merkt es. Kommt er mehrfach vor, ändern sich auch Stellen, die gar nicht gemeint waren. In beiden Fällen meldet das Skript Erfolg.

Wer genau eine Stelle meint, sagt das dem Skript auch:

```python
def ersetze(text, alt, neu):
    treffer = text.count(alt)
    if treffer != 1:
        raise SystemExit(f"Erwartet 1 Treffer, gefunden {treffer}: {alt!r}")
    return text.replace(alt, neu)
```

Bricht das Skript ab, nimmt man mehr Umgebung in den Suchtext auf, bis er eindeutig ist. Eine Zeilennummer (`sed -i '153s/…/…/'`) geht auch, sie stimmt aber nur, solange sich darüber nichts verschiebt.

Bei mehreren Ersetzungen schreibt man die Datei erst, wenn alle geklappt haben. Sonst bleibt sie nach einem Abbruch halb geändert zurück.

Die Prüfung fängt nicht alles ab: Dass der **neue** Text stimmt, sieht man erst im Vergleich, etwa mit `git diff`.

Getestet mit Python 3.14 (2026-12-22).

## Verbindungen

- [[In PowerShell bindet das Komma stärker als das Pluszeichen]] – ein Fall, in dem Text beim Ersetzen verschwand
- [[Ein Agent meldet Erfolg erst nach geprüftem Ergebnis]] – dieselbe Regel für KI-Agenten, die oft genau so Dateien ändern
- [[Ein Geheimnis-Check sucht nach echten Werten statt nach Wörtern]] – auch dort entscheidet, wie genau das Suchmuster ist
- [[Shell und Terminal]] – Strukturzettel zu diesem Thema

## Quellen

- Eigene Beobachtung und eigener Test, Dezember 2026
