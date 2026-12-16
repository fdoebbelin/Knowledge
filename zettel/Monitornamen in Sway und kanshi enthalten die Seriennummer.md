---
id: 202612151107
title: Monitornamen in Sway und kanshi enthalten die Seriennummer
type: zettel
tags:
  - linux/sway
created: 2026-12-15
---

Sway und kanshi können einen Monitor statt über seinen Anschluss (`DP-1`, `HDMI-A-1`) über seine Kennung ansprechen. Sie besteht aus Hersteller, Modell und Seriennummer, jeweils durch ein Leerzeichen getrennt:

```text
output "Dell Inc. DELL P1911 <serial>" position 0,0
```

Das ist praktisch, denn die Einstellung folgt dem Gerät, egal an welcher Buchse es steckt. Anschlussnamen können sich dagegen nach einem Neustart ändern. Wer seine Konfiguration aber in ein öffentliches Repository legt, veröffentlicht damit die Seriennummer seines Monitors.

## Kennungen anzeigen

```bash
swaymsg -p -t get_outputs
```

`-p` erzwingt lesbaren Text statt JSON, auch wenn kein Terminal angeschlossen ist. Außerhalb der Sway-Sitzung, etwa über SSH oder aus einem Skript, findet `swaymsg` Sway nur, wenn `SWAYSOCK` auf den Socket zeigt (`/run/user/<uid>/sway-ipc.*.sock`).

## Seriennummer weglassen oder schwärzen

In kanshi darf die Kennung ein Platzhalter-Muster sein. `"Dell Inc. DELL P1911 *"` passt auf jedes Gerät dieses Modells, die Seriennummer muss dann gar nicht in der Datei stehen. Das geht nur, solange nicht zwei gleiche Monitore angeschlossen sind.

Soll die Konfiguration unverändert bleiben, schwärzt ein Sammelskript die **Kopie**, bevor sie ins Repository kommt:

```bash
find <kopie>/.config/kanshi <kopie>/.config/sway -type f -exec sed -i -E \
  's/(output[[:space:]]+"[^"]* )[^" ]+"/\1<serial>"/g' {} +
```

Das Muster ersetzt das letzte Wort jeder Kennung. Meldet ein Monitor keine Seriennummer, trifft es stattdessen einen Teil des Modellnamens, und ein Platzhalter `*` wird ebenfalls ersetzt. Das Ergebnis also ansehen. Nie auf die laufende Konfiguration anwenden.

Das sed-Muster ist getestet (GNU sed, 2026-12-15), die Angaben zu Sway und kanshi stammen aus ihren Handbuchseiten.

## Verbindungen

- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – die Dateien, die man dann ins Repository legt
- [[Sway erkennt Wayland-Fenster an app_id und XWayland-Fenster an class]] – auch Fenster spricht Sway über eine Kennung an
- [[kanshi nimmt das erste passende Profil und versucht nach einem Fehler kein weiteres]] – warum ein Profil den Monitor besser über die Kennung als über den Anschluss nennt
- [[Sway und Wayland]] – Strukturzettel zu diesem Thema

## Quellen

- Handbuchseiten `sway-output(5)`, `swaymsg(1)` und `kanshi(5)`
- Eigener Test, 2026-12-15
