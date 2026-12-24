---
id: 202612241525
title: cp -a mit Punkt am Ende überträgt auch die Rechte des Quellordners
type: zettel
tags:
  - linux/dateisystem
created: 2026-12-24
---

Wer vertrauliche Dateien kopiert, legt den Zielordner gern vorher mit engen Rechten an. Die folgende Kopie macht das ohne Meldung rückgängig:

```bash
mkdir -m 700 ziel
cp -a quelle/. ziel/
stat -c %a ziel        # 755, wenn quelle 755 hat
```

`quelle/.` meint nicht nur den Inhalt, sondern den Ordner **selbst**. Mit `-a` bewahrt `cp` die Rechte von allem, was es kopiert, und setzt deshalb auch die des Zielordners neu.

## Was die Rechte des Ziels ändert

Quellordner mit 755, Zielordner vorher mit 700:

| Befehl | Zielordner danach |
|---|---|
| `cp -a quelle/. ziel/` | 755 |
| `cp -a -T quelle ziel` | 755 |
| `rsync -a quelle/ ziel/` | 755 |
| `cp -r quelle/. ziel/` | 700 |
| `cp -a --no-preserve=mode quelle/. ziel/` | 700 |
| `rsync -a --no-perms quelle/ ziel/` | 700 |
| `cp -a quelle ziel/` | 700, die Kopie liegt in `ziel/quelle` |

## Abhilfe

Am einfachsten ist die letzte Zeile: Man kopiert den Ordner **in** einen geschützten Ordner hinein. Der äußere bleibt bei 700, und andere Benutzer kommen nicht an den Inhalt, auch wenn die Dateien darin für alle lesbar sind. Die Rechte der Dateien bleiben dabei erhalten, was bei einer Sicherung meist erwünscht ist.

Ein `chmod 700 ziel` nach dem Kopieren hilft auch, lässt den Ordner aber bis dahin offen.

Getestet mit GNU coreutils 9.11 unter Fedora 45 (2026-12-24).

## Verbindungen

- [[Eine Datei aus Pythons tempfile ist nur für den Besitzer lesbar]] – der umgekehrte Fall: Rechte werden ohne Meldung enger
- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – eine Sicherung, die nicht für alle lesbar sein sollte

## Quellen

- Handbuchseite `cp(1)`, Optionen `--archive` und `--no-preserve`
- Eigener Test, 2026-12-24
