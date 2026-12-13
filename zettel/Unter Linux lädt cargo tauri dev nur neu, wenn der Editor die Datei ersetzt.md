---
id: 202612132157
title: Unter Linux lädt cargo tauri dev nur neu, wenn der Editor die Datei ersetzt
type: zettel
tags:
  - rust/tauri
created: 2026-12-13
---

Ein Tauri-Projekt ohne Bundler bekommt von `cargo tauri dev` einen eingebauten Server, der das Fenster nach dem Speichern neu lädt. Unter Windows klappte das im Test mit jeder Änderung. Unter Linux hängt es davon ab, **wie** der Editor speichert:

| Änderung an `index.html`, `style.css` oder `app.js` | Fenster |
|---|---|
| Datei durch eine neue ersetzt (so speichert Helix) | lädt nach gut einer Sekunde neu |
| vorhandene Datei überschrieben (so speichert nano) | bleibt stehen |
| Text angehängt, etwa mit `>>` | bleibt stehen |

Eine Fehlermeldung gibt es nicht. Das Fenster selbst ist nicht schuld: Der Server schickt in diesen Fällen gar keine Nachricht zum Neuladen.

Für den Rust-Teil gilt die Einschränkung nicht. Dort löste auch ein angehängter Text den Neubau aus.

## Praktisch

- Den Editor, mit dem gearbeitet wird, **vorher ausprobieren**, vor allem vor einem Kurs.
- Bleibt das Fenster stehen, hilft ein Rechtsklick ins Fenster und „Neu laden“.

Getestet mit tauri-cli 2.11.4 in einem Toolbx-Container auf Fedora 44. Ob das Verhalten gewollt oder ein Fehler ist, ist nicht geklärt. Andere Editoren als Helix und nano sind nicht geprüft.

## Verbindungen

- [[cargo tauri dev lädt auch ein Frontend ohne Bundler von selbst neu]] – wie das Neuladen gedacht ist
- [[Editoren ersetzen eine Datei beim Speichern oder überschreiben sie]] – wie man erkennt, auf welche Art ein Editor speichert

## Quellen

- Tauri-Dokumentation: [Develop](https://v2.tauri.app/develop/) (nennt den Server, nicht diese Einschränkung)
- Eigener Test, 2026-12-13
