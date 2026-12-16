---
id: 202612161049
title: kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres
type: zettel
tags:
  - linux/sway
  - linux/wayland
created: 2026-12-16
---

kanshi stellt die Monitore unter Wayland passend zur Lage ein: unterwegs nur das Laptop-Panel, am Schreibtisch mit externem Monitor, im Besprechungsraum mit Beamer. Jede Lage ist ein `profile` in der Konfiguration. Wird ein Monitor angesteckt oder abgezogen, sucht kanshi das passende Profil.

## Wann ein Profil passt

- Ein Profil passt nur, wenn es **genau die angeschlossenen Ausgaben** nennt, also keine fehlt und keine zu viel ist. Ein Profil, das nur das Laptop-Panel nennt, passt nicht mehr, sobald ein zweiter Monitor steckt.
- Auch eine Ausgabe mit `disable` zählt mit. Nennt ein Profil „Panel aus, externer Monitor an“ den Monitor nur über den Anschluss (`DP-1`), passt es auf **jeden** Monitor, der an dieser Buchse steckt.
- Passen mehrere Profile, wird das **erste** in der Datei angewendet.

## Wenn das Profil scheitert

Lässt sich das gewählte Profil nicht anwenden, etwa weil der Monitor den verlangten Modus nicht kann, gibt kanshi auf. Ein weiteres Profil, das ebenfalls gepasst hätte, versucht es **nicht**. Die Monitore behalten, was der Compositor von sich aus eingestellt hat.

Sichtbar ist das nur in der Ausgabe von kanshi:

```text
applying profile 'dock'
applying profile output 'DP-1' on connected head 'DP-1'
output 'DP-1' doesn't support mode '2560x1440@0.000000Hz'
```

Eine Zeile `configuration for profile '…' applied` fehlt dann. Läuft kanshi als Teil der Sitzung, steht die Ausgabe im Journal:

```bash
journalctl -b | grep kanshi
```

## Was daraus folgt

- Profile für Geräte, die es nicht mehr gibt, löschen. Ein vergessenes Profil weiter oben kann ein passenderes verdrängen.
- Ein Profil für einen bestimmten Monitor nennt ihn über seine Kennung mit Platzhalter, nicht über den Anschluss.
- Stimmt ein Layout nicht, zuerst in die Ausgabe von kanshi sehen, bevor man Vermutungen über die Profilauswahl anstellt.

Getestet mit kanshi 1.9 und Sway 1.11 in einer unsichtbaren Sway-Instanz mit zwei virtuellen Ausgaben (2026-12-16). Ein Profil mit `disable` und einem nicht vorhandenen Modus stand vorn und scheiterte; das zweite, passende Profil wurde nicht angewendet. Allein in der Datei griff es sofort. Ein Profil mit nur einer der zwei Ausgaben ergab `no profile matched`. Die Handbuchseite nennt nur die Regel, dass alle genannten Ausgaben angeschlossen sein müssen; Reihenfolge und Abbruch sind aus dem Test.

## Verbindungen

- [[Monitornamen in Sway und kanshi enthalten die Seriennummer]] – wie man einen Monitor über seine Kennung mit Platzhalter anspricht
- [[Monitorpositionen gehören entweder in kanshi oder in die Sway-Konfiguration]] – was gilt, wenn kanshi scheitert
- [[Sway-Regeln lassen sich in einer zweiten, unsichtbaren Sway-Instanz testen]] – die Testumgebung, in der das Verhalten nachgestellt wurde

## Quellen

- Handbuchseiten `kanshi(1)` und `kanshi(5)`
- Eigener Test, 2026-12-16
