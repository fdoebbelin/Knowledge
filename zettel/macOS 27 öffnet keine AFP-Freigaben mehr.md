---
id: 202612131311
title: macOS 27 öffnet keine AFP-Freigaben mehr
type: zettel
tags:
  - macos
  - netzwerk
created: 2026-12-13
---

AFP (Apple Filing Protocol) war lange der übliche Weg, von einem Mac auf ein Netzlaufwerk zuzugreifen. Apple hat es schrittweise entfernt:

| Version | Änderung |
|---|---|
| macOS 11 | Ein Mac kann keine Ordner mehr über AFP freigeben. |
| macOS 15.5 | Auch der Zugriff auf fremde AFP-Freigaben gilt als veraltet, Apple kündigt die Entfernung an. |
| macOS 27 | Der Zugriff ist entfernt. |

Nach dem Update auf macOS 27 scheitert die Verbindung zu einem NAS, das bisher über AFP eingebunden war. Der Finder nennt dabei den Grund nicht. Das NAS kann weiterhin in der Seitenleiste stehen, denn gefunden wird es unabhängig vom Protokoll.

Der Ersatz ist SMB. Im Finder öffnet ⌘K das Verbindungsfenster, und die Adresse legt das Protokoll fest:

```text
smb://<NAS-Adresse>
```

Auf dem NAS muss SMB eingeschaltet sein, sinnvoll sind die Versionen 2 und 3. Version 1 ist veraltet und genügt macOS 27 laut MacDailyNews nicht mehr. Alte `afp://`-Einträge in der Seitenleiste, unter den zuletzt benutzten Servern und in den Anmeldeobjekten entfernt man, sonst versucht der Mac es weiter auf dem alten Weg.

Klappt es auch über `smb://` nicht, liegt der Fehler woanders. Ob der Mac den SMB-Dienst überhaupt erreicht, zeigt:

```bash
nc -vz <NAS-Adresse> 445
```

Kommt keine Verbindung zustande, sind eine Firewall auf dem Mac oder ein ausgeschalteter Dienst auf dem NAS die nächsten Verdächtigen.

Betroffen sind auch Time-Machine-Sicherungen auf alte AirPort Time Capsules, denn diese sprechen laut MacDailyNews nur AFP oder das veraltete SMB 1. Wer darauf angewiesen ist, klärt das vor dem Update.

Nicht selbst getestet. Apple hat die Entfernung mit macOS 15.5 angekündigt, ohne eine Version zu nennen. Die Mac-Hilfe zu macOS 27 führt Adressen für SMB, NFS und WebDAV auf, aber keine mehr für AFP. Dass der Zugriff mit macOS 27 entfernt ist, sagen die unten genannten Berichte.

## Verbindungen

- [[virtiofs reicht ein Host-Verzeichnis ohne Netzwerk in die VM]] – ein Ordner für eine VM, ganz ohne Freigabeprotokoll
- [[Netzwerk und Freigaben]] – Strukturzettel zu diesem Thema

## Quellen

- Apple: [What's new for enterprise in macOS Sequoia](https://support.apple.com/en-us/121011) (Abschnitt 15.5), [Servers and shared computers you can connect to](https://support.apple.com/guide/mac-help/servers-shared-computers-connect-mac-mchlp3015/27/mac/27)
- Wikipedia: [Apple Filing Protocol](https://en.wikipedia.org/wiki/Apple_Filing_Protocol)
- MacDailyNews, 2026-12-04: [macOS 27 und AirPort Time Capsule](https://macdailynews.com/2026/12/04/upgrading-to-macos-27-quietly-ends-support-for-classic-airport-time-capsule-backups/)
- MacG, 2026-06-11: [macOS 27 ohne AFP](https://www.macg.co/macos/2026/06/macos-27-golden-gate-ne-prend-plus-en-charge-lafp-ce-qui-peut-bloquer-de-vieux-nas-309139) (zur ersten Beta)
