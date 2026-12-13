---
id: 202612132144
title: Die Ausschlussliste von zoxide muss in jeder Umgebung gleich sein
type: zettel
tags:
  - shell
created: 2026-12-13
---

Mit der Variablen `_ZO_EXCLUDE_DIRS` legt man fest, welche Verzeichnisse sich zoxide nicht merken soll. Ohne sie ist nur das Home-Verzeichnis selbst ausgeschlossen. Eine eigene Liste **ersetzt** diese Vorgabe; soll das Home-Verzeichnis ausgeschlossen bleiben, muss es mit hinein.

Die Variable wird nicht beim Einrichten der Shell fest eingetragen, sondern bei **jedem Aufruf** von zoxide gelesen, auch beim Abfragen. Dabei löscht zoxide Einträge, die nach der gerade gültigen Liste ausgeschlossen sind:

| Schritt | Home-Verzeichnis in der Datenbank |
|---|---|
| Eintragen mit eigener Liste ohne Home | vorhanden |
| eine Abfrage **ohne** die Variable | nicht angezeigt |
| Abfrage wieder mit eigener Liste | weg |

Daraus folgt: Steht die Variable nur in der Konfiguration einer Shell, gilt für ein Programm, das anders gestartet wird, wieder die Vorgabe. Ein Dateimanager, den der Fenstermanager startet, kann so Einträge entfernen, die man behalten wollte.

## Nicht alle Variablen wirken gleich

`_ZO_ECHO` verhält sich anders. Sie verändert den Code, den `zoxide init` erzeugt. Nach einer Änderung muss man diese Datei neu erzeugen, bei `_ZO_EXCLUDE_DIRS` nicht.

Getestet mit zoxide 0.11 und einer eigenen Testdatenbank (`_ZO_DATA_DIR` auf ein leeres Verzeichnis gesetzt).

## Verbindungen

- [[zoxide ordnet Verzeichnisse nach Häufigkeit und Aktualität]] – wie die gemerkten Einträge bewertet werden

## Quellen

- zoxide: [README, Abschnitt „Configuration“](https://github.com/ajeetdsouza/zoxide#configuration)
- Eigener Test, 2026-12-13
