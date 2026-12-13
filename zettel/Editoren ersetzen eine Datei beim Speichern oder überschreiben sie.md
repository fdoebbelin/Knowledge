---
id: 202612132148
title: Editoren ersetzen eine Datei beim Speichern oder überschreiben sie
type: zettel
tags:
  - linux/dateisystem
created: 2026-12-13
---

„Speichern“ sieht in jedem Editor gleich aus, auf der Festplatte passiert aber Verschiedenes:

| Art | was geschieht | Beispiel |
|---|---|---|
| **Ersetzen** | Der neue Inhalt kommt in eine neue Datei, die danach den alten Namen erhält. | Helix |
| **Überschreiben** | Die vorhandene Datei wird mit dem neuen Inhalt gefüllt. | nano |

Erkennen lässt sich das an der **Inode**, der Nummer, unter der das Dateisystem eine Datei führt. Der Name ist nur ein Verweis auf sie:

```bash
stat -c %i notiz.txt     # vor dem Speichern
stat -c %i notiz.txt     # danach: gleich = überschrieben, anders = ersetzt
```

Ersetzen ist bei einem Absturz sicherer, weil die alte Fassung bis zum Schluss vollständig bleibt.

## Wann es einen Unterschied macht

- **Programme, die Dateien beobachten**, bekommen vom System unterschiedliche Ereignisse. Ein Programm kann auf die eine Art reagieren und auf die andere nicht.
- **Feste Verknüpfungen** (Hardlinks) zeigen nach dem Ersetzen weiter auf den alten Inhalt.

Reagiert ein Werkzeug nicht auf eine gespeicherte Änderung, lohnt sich deshalb ein Versuch mit einem anderen Editor.

Getestet mit Helix 25.07 und nano auf Fedora Sway Atomic 44, jeweils in der Grundeinstellung. Die Einstellungen eines Editors können das Verhalten ändern. Die Folge für feste Verknüpfungen ist nicht eigens getestet.

## Verbindungen

- [[Unter WSL funktioniert Dateiüberwachung nur auf der Seite, auf der die Dateien liegen]] – ein anderer Grund, warum ein Programm eine Änderung nicht bemerkt

## Quellen

- Handbuchseiten `inode(7)` und `inotify(7)`
- Eigener Test, 2026-12-13
