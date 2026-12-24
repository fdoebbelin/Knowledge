---
id: 202611291848
title: logind bestimmt, was beim Zuklappen eines Notebooks passiert
type: zettel
tags:
  - linux/systemd
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/Deckelkontakt-Suspend-konfigurieren.md
---

Was beim Schließen des Deckels geschieht, regelt unter systemd der Dienst **systemd-logind**. Eine Desktop-Umgebung kann diese Aufgabe übernehmen, indem sie logind daran hindert, selbst zu handeln. Mit einem schlanken Fenstermanager ohne eigene Energieverwaltung gelten die Einstellungen von logind.

| Einstellung | wann sie gilt | Vorgabe |
|---|---|---|
| `HandleLidSwitch` | Normalfall | `suspend` |
| `HandleLidSwitchDocked` | an einer Dockingstation oder mit mehr als einem Bildschirm; hat dann Vorrang | `ignore` |
| `HandleLidSwitchExternalPower` | am Netzteil | wird ignoriert, solange nichts eingetragen ist |

Mögliche Werte sind unter anderem `ignore`, `lock`, `suspend`, `hibernate`, `suspend-then-hibernate` und `poweroff`.

## Ändern

Eigene Werte kommen in eine ergänzende Datei, etwa `/etc/systemd/logind.conf.d/10-deckel.conf`. Setzen mehrere Dateien denselben Wert, gilt die nach Namen letzte.

```ini
[Login]
HandleLidSwitch=suspend
HandleLidSwitchDocked=ignore
```

```bash
systemd-analyze cat-config systemd/logind.conf    # was insgesamt gilt
```

Sicher wirksam wird die Änderung nach einem Neustart. Wer stattdessen nur logind neu startet, sollte vorher seine Arbeit speichern, weil das die Sitzung beeinträchtigen kann.

## Wenn der Deckel nichts auslöst

Mit angeschlossenem Monitor ist das normal, denn dann gilt `HandleLidSwitchDocked` mit der Vorgabe `ignore`. Ob logind das Gerät gerade als angedockt ansieht, zeigt:

```bash
busctl get-property org.freedesktop.login1 /org/freedesktop/login1 \
  org.freedesktop.login1.Manager Docked HandleLidSwitch HandleLidSwitchDocked
```

```text
b true
s "suspend"
s "ignore"
```

`b true` in der ersten Zeile heißt: angedockt. Beobachtet auf Fedora 45 (systemd 262): Mit Monitor blieb das Notebook wach, ohne Monitor schlief es beim Zuklappen ein.

## Verbindungen

- [[Für den Ruhezustand reicht zram nicht]] – Voraussetzung, bevor man `hibernate` einträgt
- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – ergänzende Dateien statt geänderter Originale
- [[Den Akkustand liest man direkt aus sysfs]] – eine weitere Notebook-Frage ohne Zusatzprogramm

## Quellen

- systemd-Handbuch: [logind.conf](https://www.freedesktop.org/software/systemd/man/latest/logind.conf.html)
- systemd-Handbuch: [systemd-analyze](https://www.freedesktop.org/software/systemd/man/latest/systemd-analyze.html)
- Eigene Beobachtung, 2026-12-23
