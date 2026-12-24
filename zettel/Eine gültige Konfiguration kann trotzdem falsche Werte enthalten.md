---
id: 202612221217
title: Eine gültige Konfiguration kann trotzdem falsche Werte enthalten
type: zettel
tags:
  - linux
created: 2026-12-22
---

Viele Programme können ihre Konfiguration prüfen, ohne zu starten. Eine Erfolgsmeldung heißt aber nur, dass die Datei die **eingebauten** Prüfungen besteht, und die reichen verschieden weit.

Zwei Beispiele:

- `noctalia config validate` meldete für die Position eines Menüs bei `top_right`, `top-right` und dem Unsinnswort `bogus` jedes Mal `✓ Config is valid` (Noctalia 5.8). Der Wert wird dort nicht mit den erlaubten verglichen.
- `sway -C` erkennt unbekannte Befehle und ein fehlendes Hintergrundbild. Eine Tastenbelegung, die ein nicht vorhandenes Programm startet, geht dagegen ohne Meldung durch (Sway 1.11).

```bash
echo 'bindsym Mod4+t exec gibtsnicht' > test.conf
sway -C -c "$PWD/test.conf"; echo $?     # 0
```

## So prüft man richtig

1. **Den Prüfer prüfen:** einmal absichtlich einen falschen Wert eintragen. Meldet er nichts, sagt seine Zustimmung an dieser Stelle nichts aus.
2. **Die wirksame Konfiguration ansehen**, wenn das Programm sie ausgeben kann, etwa mit `noctalia config export full`. Dort stehen auch die Standardwerte. Das deckt außerdem Werte auf, die gar nicht aus der eigenen Datei stammen: Noctalia speichert Änderungen aus dem Einstellungsfenster in `~/.local/state/noctalia/settings.toml`, und diese Datei hat Vorrang vor allem in `~/.config/noctalia/`.
3. **Die Wirkung ansehen:** das Menü öffnen, die Taste drücken, einen Screenshot machen.

Das Beispiel mit Sway ist auf Fedora 44 getestet (2026-12-22), das mit Noctalia stammt aus einer Sitzung auf einem anderen Rechner.

## Verbindungen

- [[serde lässt unbekannte Felder beim Einlesen stillschweigend weg]] – ein häufiger Grund, warum ein Tippfehler in einer Konfiguration keine Meldung auslöst
- [[Sway-Regeln lassen sich in einer zweiten, unsichtbaren Sway-Instanz testen]] – die Wirkung prüfen, ohne die eigene Sitzung anzufassen
- [[Ein Agent meldet Erfolg erst nach geprüftem Ergebnis]] – warum „Config is valid“ kein geprüftes Ergebnis ist
- [[Linux-Systemverwaltung]] – Strukturzettel zu diesem Thema
- [[In TOML gehört ein Schlüssel zur zuletzt geöffneten Tabelle]] – gültiges TOML, das etwas anderes bedeutet als gemeint

## Quellen

- Eigene Beobachtung und eigener Test, 2026-12-22; Beobachtung zu `settings.toml`, 2026-12-23
