---
id: 202612132158
title: Das ffmpeg aus den Fedora-Quellen kann kein H.264 erzeugen
type: zettel
tags:
  - video/ffmpeg
  - linux
created: 2026-12-13
---

Viele Anleitungen und Skripte erzeugen Videos mit `-c:v libx264`. Auf einem Fedora-System kann das scheitern, obwohl ffmpeg installiert ist:

```text
Unknown encoder 'libx264'
```

Fedora liefert das Paket `ffmpeg-free`. Es enthält nur, was Fedora aus lizenzrechtlichen Gründen verteilen kann, und `libx264` gehört nicht dazu.

## Die Liste der Encoder täuscht

`ffmpeg -encoders` zeigt trotzdem mehrere Einträge für H.264. Das heißt nur, dass ffmpeg sie ansprechen könnte. Auf dem geprüften Rechner funktionierte keiner der drei probierten:

| Encoder | Ergebnis |
|---|---|
| `libopenh264` | `Unable to create encoder`: Installiert ist nur `noopenh264`, ein Platzhalter ohne Funktion. |
| `h264_vaapi` | `No usable encoding profile found` |
| `h264_qsv` | bricht ab |

Sicher ist nur ein kurzer Versuch:

```bash
ffmpeg -v error -f lavfi -i testsrc=d=1 -c:v libx264 -y test.mp4 && echo geht
```

## Auswege

- Einen **anderen Encoder** nehmen: `libvpx-vp9`, `libsvtav1` und `mpeg4` funktionierten. Nicht jedes Abspielgerät kann diese Formate.
- Ein **anderes ffmpeg** benutzen: Das Paket von Homebrew hängt von `x264` ab. Es wurde hier nicht installiert und getestet.

Ein Skript, das auf mehreren Systemen laufen soll, prüft den Encoder am besten am Anfang und nennt ihn in der Fehlermeldung.

Getestet mit `ffmpeg-free` 8.1.2 auf Fedora Sway Atomic 44.

## Verbindungen

- [[ffmpeg fügt gleichartige Clips zusammen, ohne neu zu kodieren]] – dafür ist kein Encoder nötig
- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – woher man auf einem unveränderlichen System andere Programme bekommt

## Quellen

- Paketbeschreibung von `noopenh264` (`rpm -qi noopenh264`)
- Eigener Test, 2026-12-13
