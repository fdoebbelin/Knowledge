---
id: 202612271223
title: Ein eigenes Image prüft man in Stufen, vom Container bis zur Testmaschine
type: zettel
tags:
  - linux/atomic
  - container/podman
created: 2026-12-27
---

Ein eigenes bootc-Image zu starten dauert, ein Container ist in Sekunden da. Deshalb prüft man in Stufen: erst billig und schnell, erst zuletzt auf echter Hardware. Jede Stufe fängt eine andere Art von Fehler.

| Stufe | wie | findet |
|---|---|---|
| 0 Bau | `RUN bootc container lint` als letzte Zeile im Containerfile | typische Fehler im Aufbau des Images, schon beim Bauen |
| 1 Container | `podman run --rm <image> rpm -q nu helix` | fehlende Pakete, Abhängigkeiten, Dateikonflikte – ohne Booten |
| 2 VM | aus dem Image ein Plattenabbild bauen und in QEMU mit `-snapshot` starten | Fehler beim Start, in Diensten und in der Anmeldung |
| 3 Testrechner | ein echter Rechner folgt einem eigenen Tag, etwa `:testing` | Treiber, Monitore, echte Arbeitsabläufe |

Erst wenn Stufe 3 einige Tage gut lief, bekommt derselbe Stand das Tag für alle Rechner.

## Hinweise

- `bootc container lint` bricht den Bau ab, wenn es Probleme findet. `--fatal-warnings` macht auch Warnungen zu Fehlern.
- Mit `-snapshot` schreibt QEMU nichts in das Abbild zurück, jeder Lauf beginnt frisch.
- Ein frisch installierter und ein aktualisierter Rechner verhalten sich nicht immer gleich, denn `/var` wird nur beim ersten Image befüllt. Für Stufe 2 lohnt es sich, beide Wege zu prüfen.
- Das Werkzeug für Stufe 2 ist im Umbruch. Der bootc-image-builder geht in `image-builder` auf, die Optionen heißen dort anders. Vor dem Abschreiben älterer Befehle die aktuelle Dokumentation lesen.

Das Stufenmodell ist eine Arbeitsweise, keine Vorgabe der Werkzeuge. `bootc container lint` und `-snapshot` sind an der Dokumentation geprüft, nichts davon ausprobiert.

## Verbindungen

- [[podman build holt ein neueres Basis-Image nur mit --pull]] – warum ein Neubau anders ausfallen kann als der geprüfte Stand
- [[Ein vollständiger Image-Name legt die Registry fest]] – Tags und Namen des eigenen Images
- [[Ein qcow2-Overlay ist ohne seine unveränderte Basis wertlos]] – wie QEMU Änderungen getrennt vom Abbild hält
- [[Ein transient installiertes Paket verschwindet aus usr, aber nicht aus etc und var]] – ein Werkzeug vor Stufe 0 ausprobieren

## Quellen

- bootc: [bootc-container-lint(8)](https://bootc.dev/bootc/man/bootc-container-lint.8.html)
- osbuild: [Hinweis zur Ablösung des bootc-image-builder](https://osbuild.org/docs/bootc/deprecation-notice/)
