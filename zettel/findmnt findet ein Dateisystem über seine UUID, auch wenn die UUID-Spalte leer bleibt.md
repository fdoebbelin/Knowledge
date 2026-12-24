---
id: 202612241524
title: findmnt findet ein Dateisystem über seine UUID, auch wenn die UUID-Spalte leer bleibt
type: zettel
tags:
  - linux/dateisystem
created: 2026-12-24
---

Ein Skript, das auf eine externe Platte schreibt, erkennt sie am besten an der **UUID** ihres Dateisystems. Gerätename und Einhängepunkt können sich ändern. `findmnt` sagt, ob und wo es eingehängt ist.

Naheliegend ist, sich alle UUIDs ausgeben zu lassen und darin zu suchen. Das kann ins Leere laufen: Für einen normalen Benutzer blieb die Spalte `UUID` auf Fedora 45 leer, ohne Fehlermeldung. Das Skript hält die Platte dann für nicht eingehängt.

```bash
findmnt -rn -o UUID,TARGET                 # UUID-Spalte kann leer sein
findmnt -rn -S UUID=<uuid> -o TARGET       # sucht gezielt danach
```

Der zweite Weg gibt `findmnt` die UUID als **Suchbegriff** und fand das Dateisystem auch ohne root.

Bei btrfs können mehrere Zeilen kommen, weil Subvolumes an verschiedenen Stellen eingehängt sind und dieselbe UUID tragen. Ein Skript sollte damit rechnen. Kommt gar keine Zeile, ist das Dateisystem nicht eingehängt.

Getestet unter Fedora 45 (2026-12-24).

## Verbindungen

- [[Eine Quelle löscht man erst, wenn die Kopie geprüft ist]] – was nach dem Finden des Ziels kommt
- [[Eine neu geschriebene GPT bekommt neue Partitions-GUIDs, und Windows bricht mit 0xc0000225 ab]] – Partitionen haben eigene Kennungen, die man nicht mit der UUID des Dateisystems verwechseln darf

## Quellen

- Handbuchseite `findmnt(8)`, Option `--source`
- Eigener Test, 2026-12-24
