---
id: 202612221219
title: Ein gescanntes PDF ohne Textebene liest man als Bilder
type: zettel
tags:
  - shell
created: 2026-12-22
---

Ein PDF kann Text enthalten oder nur Bilder von Seiten. Auf dem Bildschirm sieht beides gleich aus, aber in einem reinen Scan findet keine Suche etwas. Bevor man ein Dokument auswertet, prüft man das mit den Poppler-Werkzeugen:

```bash
pdftotext datei.pdf - | wc -c    # etwa ein Zeichen je Seite: nur Bilder
pdffonts datei.pdf               # keine Schriften aufgelistet: kein Text
pdfimages -list datei.pdf        # ein großes Bild je Seite: ein Scan
```

Das eine Zeichen je Seite ist der Seitenumbruch, den `pdftotext` immer ausgibt. Ein Scan mit 320 Seiten lieferte genau 320 Zeichen. Wer nur prüft, ob die Ausgabe leer ist, übersieht den Fall.

Für einzelne Seiten genügt es, sie als Bild auszugeben und anzusehen. Das hilft auch einem KI-Agenten, der Bilder lesen kann:

```bash
pdftoppm -r 80 -png -f 93 -l 94 datei.pdf seite
```

`-f` und `-l` zählen die Seiten der Datei. Die gedruckte Seitenzahl weicht oft ab, etwa wenn der Umschlag fehlt. Den Versatz notiert man sich einmal. Reichen 80 dpi nicht zum Lesen, erhöht man `-r`.

Soll das ganze Dokument durchsuchbar werden, braucht es eine Texterkennung (OCR), zum Beispiel mit Tesseract.

Die Befehle sind an einem selbst erzeugten Bild-PDF getestet (2026-12-22), die Texterkennung nicht.

## Verbindungen

- [[Auf einem deutschen System findet grep die englischen Feldnamen nicht]] – noch ein Fall, in dem eine leere Suche nicht heißt, dass nichts da ist
- [[RAG gibt dem Modell passende Textstellen aus den eigenen Dokumenten mit]] – ohne Textebene findet auch ein solches System nichts
- [[Shell und Terminal]] – Strukturzettel zu diesem Thema

## Quellen

- Handbuchseiten [pdftotext(1)](https://manpages.debian.org/stable/poppler-utils/pdftotext.1.en.html) und [pdftoppm(1)](https://manpages.debian.org/stable/poppler-utils/pdftoppm.1.en.html)
- Eigener Test, 2026-12-22
