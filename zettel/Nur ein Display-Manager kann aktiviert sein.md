---
id: 202612132150
title: Nur ein Display-Manager kann aktiviert sein
type: zettel
tags:
  - linux/systemd
created: 2026-12-13
---

Ein Display-Manager zeigt den grafischen Anmeldebildschirm. SDDM, GDM und greetd sind Beispiele. Mehrere dürfen installiert sein, aber nur einer kann unter systemd **aktiviert** sein.

Der Grund ist ein gemeinsamer Zweitname. Die Dienste tragen in ihrer Unit-Datei dieselbe Zeile:

```ini
[Install]
Alias=display-manager.service
```

Beim Aktivieren legt systemd unter diesem Namen eine Verknüpfung in `/etc/systemd/system/` an. Ist der Name schon vergeben, scheitert der Befehl:

```text
Failed to enable unit: File '…/display-manager.service' already exists and is a symlink to …
```

## Wechseln

Die Reihenfolge ist also: erst den alten abschalten, dann den neuen einschalten.

```bash
systemctl status display-manager.service     # welcher ist es gerade?
sudo systemctl disable sddm.service
sudo systemctl enable greetd.service
sudo systemctl reboot
```

Kürzer geht es mit `sudo systemctl enable --force greetd.service`: `--force` ersetzt die vorhandene Verknüpfung.

Der Zusatz `--now` gehört hier **nicht** an `disable`. Er würde den laufenden Anmeldedienst sofort beenden und damit die grafische Sitzung, in der man gerade arbeitet.

Für den Fall, dass der neue Anmeldebildschirm schwarz bleibt, sollte man den Rückweg kennen: Strg+Alt+F3 öffnet eine Textkonsole. Dort macht man den Tausch in umgekehrter Richtung rückgängig.

Fehlermeldung und `--force` sind mit zwei Beispieldiensten in einem Testverzeichnis getestet. Der Wechsel von SDDM zu greetd hat auf Fedora Sway Atomic 45 geklappt (2026-12-22). Der Rückweg ist nicht erprobt.

## Verbindungen

- [[Der Display-Manager bestimmt mit, welchen PATH die Sitzung bekommt]] – was nach dem Wechsel in der Sitzung fehlen kann
- [[Der Anmeldebildschirm kennt die Einstellungen der Sitzung nicht]] – was man im neuen Anmeldebildschirm einstellen muss
- [[Eine systemd-Vorlage dient vielen Instanzen]] – auch dort steuert der Name, was systemd startet
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – Dienste, die nicht auf die Anmeldung warten
- [[loginctl zeigt, auf welcher Konsole die grafische Sitzung läuft]] – welche Taste wohin führt, und der Weg zurück ohne Taste

## Quellen

- Handbuchseite `systemd.unit(5)`, Abschnitt zu `Alias=`
- Eigener Test, 2026-12-13 und 2026-12-24
