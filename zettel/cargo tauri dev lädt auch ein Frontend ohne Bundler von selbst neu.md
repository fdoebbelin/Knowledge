---
id: 202612131301
title: cargo tauri dev lädt auch ein Frontend ohne Bundler von selbst neu
type: zettel
tags:
  - rust/tauri
created: 2026-12-13
---

Das automatische Neuladen kennt man von Vite: Datei speichern, das Fenster zeigt den neuen Stand. Ein Tauri-Projekt ohne Node und Bundler kann das ebenfalls. Zeigt `frontendDist` auf einen Ordner und ist keine `devUrl` eingetragen, startet die Tauri-CLI einen eigenen kleinen Server für die statischen Dateien:

```json
"build": {
  "frontendDist": "../src"
}
```

```nu
cargo tauri dev
```

Nach dem Speichern von `index.html`, `style.css` oder `app.js` lädt das Fenster nach etwa einer Sekunde neu. Alles, was nur im Speicher der Seite stand, ist danach weg.

Mit `cargo tauri dev --no-dev-server` bleibt das Neuladen aus. Das ist eine gute Gegenprobe, wenn eine Änderung nicht ankommt. Von Hand geht es dann über einen Rechtsklick ins Fenster und „Neu laden“.

Änderungen am Rust-Teil sind ein anderer Weg: Dort übersetzt die CLI neu und startet die ganze Anwendung.

Geprüft unter Windows 11 mit tauri-cli 2.11.4: drei Dateiarten geändert, jedes Mal neu geladen; mit `--no-dev-server` nach 45 Sekunden keine Reaktion. Unter Linux lädt das Fenster nur neu, wenn der Editor die Datei beim Speichern ersetzt. Die Dokumentation nennt den eingebauten Server und den Schalter, sagt zum Neuladen ohne eigenes Werkzeug aber nichts Ausdrückliches.

## Verbindungen

- [[Unter Linux lädt cargo tauri dev nur neu, wenn der Editor die Datei ersetzt]] – die Einschränkung unter Linux
- [[withGlobalTauri macht Tauri ohne Bundler nutzbar]] – die Einstellung, mit der ein Projekt ganz ohne Node auskommt
- [[Unter WSL funktioniert Dateiüberwachung nur auf der Seite, auf der die Dateien liegen]] – ein Grund, warum Neuladen trotzdem ausbleiben kann
- [[Ohne icon.ico bricht der Bau einer Tauri-App unter Windows ab]] – ohne die Datei startet der Entwicklungslauf dort nicht
- [[Desktop-Apps mit Tauri]] – Strukturzettel zu diesem Thema

## Quellen

- Tauri-Dokumentation: [Develop](https://v2.tauri.app/develop/), [Command Line Interface](https://v2.tauri.app/reference/cli/)
