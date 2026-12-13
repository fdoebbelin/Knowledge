---
id: 202612132152
title: Eine einzelne Flatpak-App kann eine ganze Laufzeitumgebung festhalten
type: zettel
tags:
  - linux/flatpak
created: 2026-12-13
---

Flatpak-Programme bringen ihre Grundbibliotheken nicht selbst mit, sondern teilen sie sich in einer **Laufzeitumgebung** (Runtime). Das spart Platz, solange viele Programme dieselbe Version nutzen.

Stellt ein Entwickler sein Programm nicht um, bleibt für dieses eine Programm eine ältere Version installiert. Sie belegt rund ein Gigabyte:

| Runtime | Größe | gebraucht von |
|---|---|---|
| GNOME 51 | 1,1 GB | vier Programmen |
| GNOME 50 | 1,1 GB | einem Programm |
| KDE 5.15 | 1,0 GB | einem Programm |

Der Platzbedarf eines kleinen Programms ist also nicht seine eigene Größe. Es kommt darauf an, ob es eine Runtime als einziges braucht.

## Nachsehen

```bash
flatpak list --app --columns=application,runtime | sort -k2     # wer braucht was?
flatpak list --runtime --columns=application,branch,size        # wie groß?
```

Entfernt man das letzte Programm einer Runtime, bleibt diese zunächst liegen. Aufgeräumt wird ausdrücklich, und der Befehl zeigt vor dem Löschen, was er entfernen will:

```bash
flatpak uninstall --unused
```

Eine alte Runtime ist auch eine Frage der Sicherheit: Nach dem Ende ihrer Pflege bekommt sie keine Korrekturen mehr. Flatpak weist dann beim Aktualisieren darauf hin.

Die Zahlen stammen von einem Rechner mit 17 Programmen, Dezember 2026.

## Verbindungen

- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – Laufzeitumgebungen kommen aus denselben Quellen
- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – dieselbe Laufzeitumgebung aus Sicht der Entwicklung

## Quellen

- Flatpak-Dokumentation: [Runtimes](https://docs.flatpak.org/en/latest/available-runtimes.html)
- Eigene Auswertung, 2026-12-13
