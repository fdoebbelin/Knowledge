---
id: 202611291735
title: SMART-Werte helfen zu entscheiden, ob man eine SSD tauscht
type: zettel
tags:
  - hardware
created: 2026-11-29
herkunft: 02-Tech/Linux/UEFI-Boot/03-btrfs und SMART im Live-System prüfen.md
---

Datenträger führen über **SMART** Buch über sich selbst. Mit `smartctl` aus den `smartmontools` liest man das aus. Die Werte sind ein Hinweis. Weder beweisen sie Gesundheit, noch sagt jeder Wert über null den Ausfall voraus.

Auf Fedora Atomic prüft man am einfachsten aus einem **Live-System**. Fehlt `smartctl` dort, lässt es sich für diese Sitzung nachinstallieren, am installierten System ändert das nichts.

```bash
sudo smartctl -H /dev/sdX            # Gesamturteil des Laufwerks
sudo smartctl -x /dev/sdX            # alle Angaben
sudo smartctl -t long /dev/sdX       # ausführlichen Selbsttest starten
sudo smartctl -l selftest /dev/sdX   # dessen Ergebnis
```

Meldet `-H` einen schlechten Zustand, ist das Laufwerk laut Handbuch bereits ausgefallen oder erwartet den Ausfall binnen 24 Stunden. Ein gutes Urteil ist keine Entwarnung.

## Attribute mit Vorsicht lesen

Das Handbuch weist darauf hin, dass die **Bedeutung der Attribute Sache der Hersteller** ist und SSDs manche anders verwenden. Man vergleicht deshalb mit den Angaben zum eigenen Modell. „Pre-fail“ in der Ausgabe bezeichnet die Art des Attributs und heißt nicht, dass ein Ausfall bevorsteht.

Für **drehende Festplatten** (nicht SSDs) hat Backblaze ausgewertet: Bei den Attributen 5, 187, 188, 197 und 198 lohnt ab einem Rohwert über null ein genauerer Blick. Mindestens einer lag bei 76,7 % der ausgefallenen und bei 4,2 % der laufenden Platten über null. Fast ein Viertel der ausgefallenen Platten gab auf diesem Weg also keine Warnung.

## Entscheiden

Für einen Tausch sprechen ein schlechtes Gesamturteil, ein abgebrochener Selbsttest oder steigende Fehlerzähler, vor allem zusammen mit Fehlern im Dateisystem. In jedem Fall schützt nur eine Sicherung auf einem anderen Datenträger.

Eine Bewertungstabelle für Schulungs-PCs steht im Arbeitsblatt [[btrfs-Pruefung-Live-System.pdf]]. Ihre Schwellen sind Faustregeln für diesen Einsatz, keine Herstellerangaben.

## Verbindungen

- [[Ein beschädigtes btrfs prüft man zuerst nur lesend]] – die Prüfung auf der Ebene darüber
- [[ddrescue rettet zuerst das Lesbare und merkt sich den Stand]] – Daten holen, wenn das Laufwerk Fehler zeigt
- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – auch eine Sicherung zählt erst, wenn sie geprüft ist

## Quellen

- Debian-Handbuchseite: [smartctl(8)](https://manpages.debian.org/trixie/smartmontools/smartctl.8.en.html)
- Backblaze: [What SMART Stats Tell Us About Hard Drives](https://www.backblaze.com/blog/what-smart-stats-indicate-hard-drive-failures/)
