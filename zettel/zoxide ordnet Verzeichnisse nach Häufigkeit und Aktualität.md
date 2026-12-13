---
id: 202612132143
title: zoxide ordnet Verzeichnisse nach Häufigkeit und Aktualität
type: zettel
tags:
  - shell
created: 2026-12-13
---

zoxide merkt sich, in welche Verzeichnisse man wechselt. Danach genügt ein Teil des Namens, um wieder hinzukommen: `z kurs` statt des ganzen Pfads.

Passen mehrere Verzeichnisse, gewinnt das mit der höchsten Bewertung. Sie verbindet zwei Größen, auf Englisch *frequency* und *recency*, zusammengezogen **frecency**:

- **Häufigkeit:** Jeder Besuch erhöht den Punktestand.
- **Aktualität:** Ein Besuch in der letzten Stunde vervielfacht ihn, ein lange zurückliegender verkleinert ihn.

Ein Verzeichnis, das man früher ständig brauchte, verliert so gegen eines, an dem man heute arbeitet.

## Wie die Suche passt

- Mehrere Begriffe grenzen ein, und ihre **Reihenfolge zählt**: Für `…/b/kurs` trifft `b kurs`, aber nicht `kurs b`.
- Der letzte Begriff muss im **letzten Teil** des Pfads vorkommen. `z projekte` findet also nicht `projekte/kurs`.

Ohne zu springen zeigt man Treffer und Bewertungen so an:

```bash
zoxide query kurs      # bester Treffer
zoxide query -ls       # alle Einträge mit Bewertung
```

Am Anfang ist die Datenbank leer. zoxide kennt nur, was man mit eingerichteter Shell schon einmal besucht hat.

Die Regeln der Suche sind mit zoxide 0.11 getestet, die Gewichtung stammt aus der Dokumentation.

## Verbindungen

- [[Ein Programm kann das Arbeitsverzeichnis seiner Shell nicht ändern]] – warum zoxide in der Shell eingerichtet werden muss
- [[Die Ausschlussliste von zoxide muss in jeder Umgebung gleich sein]] – welche Verzeichnisse gar nicht erst gemerkt werden

## Quellen

- zoxide-Wiki: [Algorithm](https://github.com/ajeetdsouza/zoxide/wiki/Algorithm)
- Eigener Test, 2026-12-13
