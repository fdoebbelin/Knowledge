---
id: 202612131302
title: Ohne icon.ico bricht der Bau einer Tauri-App unter Windows ab
type: zettel
tags:
  - rust/tauri
  - windows
created: 2026-12-13
---

Ein Tauri-Projekt, das nur für Linux gedacht war, kommt mit PNG-Symbolen aus. Unter Windows bricht derselbe Quelltext beim Bauen ab, und zwar erst ganz am Ende, wenn alle Abhängigkeiten schon übersetzt sind:

```text
`…\src-tauri\icons/icon.ico` not found; required for generating
a Windows Resource file during tauri-build
```

Das Symbol wird in die `.exe` eingebettet, deshalb braucht es schon der Bau und nicht erst das Paketieren. Auch `cargo tauri dev` scheitert daran.

Die fehlende Datei erzeugt die Tauri-CLI aus einem vorhandenen PNG. Laut Dokumentation soll es quadratisch sein und Transparenz haben:

```nu
cargo tauri icon src-tauri/icons/icon.png
```

Der Befehl legt gleich alle Formate an, auch die für macOS, Android und iOS. Wer nur für Windows ergänzen will, behält `icon.ico` und löscht die übrigen neuen Dateien.

Geprüft unter Windows 11 mit tauri-cli 2.11.4: Abbruch ohne die Datei, erfolgreicher Bau mit ihr. Ein Eintrag für die Datei in `tauri.conf.json` war dafür nicht nötig. Die Dokumentation führt die Datei als Symbol für Windows auf, nennt sie aber nicht als Voraussetzung für den Bau.

## Verbindungen

- [[cargo tauri init nennt das Cargo-Paket app]] – eine weitere Falle beim Einrichten, die erst spät auffällt
- [[cargo tauri dev lädt auch ein Frontend ohne Bundler von selbst neu]] – der Entwicklungslauf, der hier scheitert
- [[Desktop-Apps mit Tauri]] – Strukturzettel zu diesem Thema

## Quellen

- Tauri-Dokumentation: [App Icons](https://v2.tauri.app/develop/icons/)
