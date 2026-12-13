---
id: 202612132149
title: xdg-mime legt das Standardprogramm je Dateityp fest
type: zettel
tags:
  - linux
created: 2026-12-13
---

Welches Programm eine Datei öffnet, hängt unter Linux nicht an der Dateiendung, sondern am **MIME-Typ**, etwa `application/pdf`. Jedem Typ ist eine Desktop-Datei zugeordnet, also der Starter eines Programms.

Abfragen und ändern kann man das ohne grafische Einstellungen:

```bash
xdg-mime query filetype bericht.pdf          # Welcher Typ ist das?
xdg-mime query default application/pdf       # Welches Programm ist zuständig?
xdg-mime default org.mozilla.firefox.desktop application/pdf
```

Hinter der Desktop-Datei dürfen mehrere Typen stehen. Für ein Office-Programm setzt man so alle Formate mit einem Befehl.

Das Ergebnis steht als einfacher Text in `~/.config/mimeapps.list`:

```ini
[Default Applications]
application/pdf=org.mozilla.firefox.desktop
```

Die Einstellung gilt für den eigenen Benutzer und wirkt überall, wo Programme die Datei über `xdg-open` weiterreichen, zum Beispiel aus einem Dateimanager im Terminal.

## Praktisch

- Den Namen der Desktop-Datei bei systemweit installierten Flatpaks zeigt `ls /var/lib/flatpak/exports/share/applications/`.
- Öffnet sich das falsche Programm, zuerst den **erkannten** Typ prüfen. Er kann von der Erwartung abweichen: Eine sehr kurze CSV-Datei wurde im Test als `text/plain` erkannt, nicht als `text/csv`.

Setzen und Abfragen sind auf Fedora Sway Atomic 44 getestet.

## Verbindungen

- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – davon hängt ab, wo die Desktop-Datei eines Programms liegt

## Quellen

- freedesktop.org: [MIME Applications Associations](https://specifications.freedesktop.org/mime-apps-spec/latest/)
- Eigener Test, 2026-12-13
