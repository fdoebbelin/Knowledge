---
id: 202612161057
title: Eine Datei aus Pythons tempfile ist nur für den Besitzer lesbar
type: zettel
tags:
  - python/tooling
  - linux/dateisystem
created: 2026-12-16
---

Eine Datei ersetzt man sicher in drei Schritten: den neuen Inhalt in eine temporäre Datei im selben Ordner schreiben, sie mit `fsync` auf die Platte bringen und sie dann über die alte Datei umbenennen. Das Umbenennen geschieht in einem Schritt, deshalb sieht niemand eine halb geschriebene Datei.

Für die temporäre Datei liegt Pythons Modul `tempfile` nahe. Es legt Dateien aber absichtlich mit den Rechten **`0o600`** an: Nur der Besitzer darf lesen und schreiben. Nach dem Umbenennen hat die ersetzte Datei diese Rechte. Aus einer für alle lesbaren Datei wird so ohne Meldung eine private.

## Abhilfe

Die temporäre Datei selbst anlegen, so wie es auch ein gewöhnliches `open()` tut:

```python
fd = os.open(pfad_tmp, os.O_CREAT | os.O_EXCL | os.O_WRONLY, 0o666)
```

`0o666` ist nur der Wunsch; die **umask** des Prozesses nimmt davon Rechte weg. Mit der üblichen umask `0o022` entsteht `0o644`, wie bei jeder neuen Datei. `O_EXCL` sorgt dafür, dass keine vorhandene Datei überschrieben wird.

Gibt es die Zieldatei schon, übernimmt man besser deren Rechte (`os.stat` und `os.chmod`) vor dem Umbenennen.

Getestet am 2026-12-16 mit Python 3.15 unter Linux: `mkstemp` ergab `0o600`, `os.open(…, 0o666)` bei umask `0o022` ergab `0o644`.

## Verbindungen

- [[Editoren ersetzen eine Datei beim Speichern oder überschreiben sie]] – dasselbe Ersetzen über eine neue Datei, wie es viele Editoren beim Speichern tun
- [[cp -a mit Punkt am Ende überträgt auch die Rechte des Quellordners]] – der umgekehrte Fall: Rechte werden ohne Meldung weiter

## Quellen

- Python-Dokumentation: [tempfile.mkstemp](https://docs.python.org/3/library/tempfile.html#tempfile.mkstemp)
- Eigener Test, 2026-12-16
