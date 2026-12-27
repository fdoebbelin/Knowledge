---
id: 202612271222
title: Flatpaks kommen nicht ins bootc-Image, sondern werden beim Start nachinstalliert
type: zettel
tags:
  - linux/atomic
  - linux/flatpak
created: 2026-12-27
---

Wer ein eigenes Systemabbild baut, möchte die Programme mit Oberfläche gern gleich mitliefern. Bei Flatpaks geht das nicht gut:

- Systemweite Flatpaks liegen in `/var/lib/flatpak`. Inhalte aus dem Image kommen unter `/var` nur beim **ersten** Image an, spätere Image-Updates erreichen sie nicht.
- Unter `/usr` wären sie nur lesbar und ließen sich nie aktualisieren.

Ins Image gehört deshalb nur die **Liste** der gewünschten Programme. Installiert wird auf dem Rechner selbst. Dafür kennt Flatpak ab Version 1.17 Dateien in `/etc/flatpak/preinstall.d/` (oder `/usr/share/flatpak/preinstall.d/`):

```ini
# /etc/flatpak/preinstall.d/schulung.preinstall
[Flatpak Preinstall md.obsidian.Obsidian]
Branch=stable
```

`flatpak preinstall -y` gleicht danach ab: Es installiert, was in der Liste steht, und entfernt, was daraus gestrichen wurde. Eine geänderte Liste in einem neuen Image wirkt also beim nächsten Lauf auf allen Rechnern.

## Was man selbst einrichten muss

- Laut Handbuch soll das Betriebssystem `flatpak preinstall -y` beim Start aufrufen. Flatpak selbst bringt dafür keinen Dienst mit, das eigene Image braucht also eine systemd-Unit, die nach dem Netzwerk läuft.
- Wer ein vorinstalliertes Programm deinstalliert, bekommt es nicht wieder aufgedrängt.
- Ob die Flatpak-Version auf dem eigenen Fedora schon `preinstall` kennt, vorher mit `flatpak preinstall --help` prüfen.

An Handbuchseite und Änderungsliste von Flatpak geprüft, nicht ausprobiert.

## Verbindungen

- [[bootc aktualisiert das Betriebssystem als Container-Image]] – warum `/var` nur beim ersten Image befüllt wird
- [[Flatpaks brauchen auf Fedora Sway Atomic einen eigenen Update-Timer]] – auch die Updates muss man selbst anstoßen
- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – wo die Programme landen
- [[Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an]] – derselbe Grund, eine andere Lösung

## Quellen

- Flatpak: [flatpak-preinstall(1)](https://github.com/flatpak/flatpak/blob/main/doc/flatpak-preinstall.xml); [NEWS](https://github.com/flatpak/flatpak/blob/main/NEWS), Abschnitt „Changes in 1.17.0“
