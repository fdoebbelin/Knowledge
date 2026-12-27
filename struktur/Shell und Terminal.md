---
id: 202612132159
title: Shell und Terminal
type: struktur
tags:
  - shell
created: 2026-12-13
---

Zwischen Tastatur und Programm liegen zwei Schichten: das Terminalprogramm, das Zeichen darstellt, und die Shell, die Befehle startet. Der Lesepfad beginnt bei der Shell und dem Wechseln von Verzeichnissen und geht dann zu dem, was beim Einrichten eines neuen Terminalprogramms und des Prompts auffällt. Danach geht es um Fallen, wenn ein Skript Befehlsausgaben auswertet, und zuletzt um die Gegenseite: eigene Kommandozeilenwerkzeuge.

## Verzeichnisse wechseln

- [[Ein Programm kann das Arbeitsverzeichnis seiner Shell nicht ändern]] – warum `cd` zur Shell gehört und Dateimanager eine Hilfsfunktion brauchen
- [[zoxide ordnet Verzeichnisse nach Häufigkeit und Aktualität]] – schnell zu Verzeichnissen springen, die man schon kennt
- [[Die Ausschlussliste von zoxide muss in jeder Umgebung gleich sein]] – warum Einträge scheinbar grundlos verschwinden

## Was die Shell ersetzt

- [[In Anführungszeichen ist die Tilde kein Home-Verzeichnis]] – die Falle bei Pfaden mit Leerzeichen
- [[Ein Suchmuster ohne Treffer bleibt in Bash als Text stehen]] – warum ein Sternchen in der Fehlermeldung auftaucht

## Das Terminalprogramm

- [[Terminfo-Einträge lassen sich ohne Root-Rechte installieren]] – wenn Programme das neue Terminal nicht kennen
- [[Ein Host-Programm kann ein Terminal aus der Flatpak-Sandbox nicht benennen]] – eine Meldung, die nach einem Konfigurationsfehler aussieht
- [[Eine Schriftgröße in Punkt ist um ein Drittel größer als dieselbe Zahl in Pixel]] – warum die gleiche Zahl verschieden groß aussieht
- [[Eine Schriftart muss dort installiert sein, wo das Terminal läuft]] – warum trotz Installation Kästchen erscheinen
- [[Nerd Fonts gibt es mit drei Symbolbreiten]] – die passende Variante für das Terminal
- [[Ein Terminal-Multiplexer lässt Programme weiterlaufen, wenn das Fenster zugeht]] – Programme vom Fenster trennen und später zurückkehren
- [[Ob ein Split horizontal heißt, hängt vom Programm ab]] – `h` und `v` in Sway, tmux, Vim und Helix

## Prompt und Konfiguration

- [[In TOML gehört ein Schlüssel zur zuletzt geöffneten Tabelle]] – warum eine Einstellung ohne Meldung wirkungslos bleibt
- [[In TOML setzt ein Backslash die Zeile nur zwischen doppelten Anführungszeichen fort]] – lange Werte auf mehrere Zeilen verteilen
- [[Ein ungültiger Wert kann die ganze Konfigurationsdatei außer Kraft setzen]] – warum auf einmal mehrere Einstellungen nicht gelten
- [[Das Init-Skript von Starship enthält den festen Pfad des Programms]] – was beim Verschieben des Programms und in Containern zu beachten ist

## Ausgaben in Skripten auswerten

- [[Auf einem deutschen System findet grep die englischen Feldnamen nicht]] – übersetzte Ausgaben und `LC_ALL=C`
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – warum `grep -q` mit `pipefail` manchmal falsch antwortet
- [[grep ohne Dateinamen wartet auf Eingabe]] – warum ein Skript bei leerer Dateiliste stehen bleibt
- [[Ein gescanntes PDF ohne Textebene liest man als Bilder]] – warum die Suche in manchen PDFs nichts findet

## Dateien per Skript ändern

- [[Ein Skript prüft vor dem Ersetzen die Zahl der Treffer]] – stille Fehler beim Suchen und Ersetzen verhindern

## Kommandozeilenwerkzeuge bauen

- [[clap zeigt die Usage-Zeile nicht bei jedem Bedienfehler]] – woran ein Test die Fehler eines Rust-Werkzeugs zuverlässig erkennt

Was an einer bestimmten Shell besonders ist, steht unter [[Nushell]].
