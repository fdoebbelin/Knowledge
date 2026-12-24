---
id: 202612131304
title: Desktop-Apps mit Tauri
type: struktur
tags:
  - rust/tauri
created: 2026-12-13
---

Tauri verbindet eine Oberfläche aus HTML, CSS und JavaScript mit einem Programm in Rust. Der Lesepfad folgt einem kleinen Projekt ohne Node: aufsetzen, entwickeln, Daten übergeben, ausliefern. Die Entwicklungsumgebung auf einem unveränderlichen Linux steht unter [[Entwickeln auf Fedora Atomic]].

## Ein Projekt aufsetzen

- [[withGlobalTauri macht Tauri ohne Bundler nutzbar]] – Tauri mit `cargo` allein
- [[cargo tauri init nennt das Cargo-Paket app]] – der Binärname, der erst beim Paketieren auffällt
- [[Ohne icon.ico bricht der Bau einer Tauri-App unter Windows ab]] – was einem Projekt fehlt, das nur für Linux gedacht war

## Entwickeln

- [[cargo tauri dev lädt auch ein Frontend ohne Bundler von selbst neu]] – Änderungen sofort sehen, auch ohne Vite
- [[Unter Linux lädt cargo tauri dev nur neu, wenn der Editor die Datei ersetzt]] – warum das Fenster unter Linux manchmal stehen bleibt
- [[Tauri und Vite müssen denselben festen Port verwenden]] – die Verbindung zwischen Fenster und Entwicklungsserver
- [[serde lässt unbekannte Felder beim Einlesen stillschweigend weg]] – warum Daten zwischen Oberfläche und Rust verloren gehen können

## Ausliefern

- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – die zentrale Regel fürs Ausliefern
- [[AppImages lassen sich in Toolbx nicht bauen]] – warum Flatpak statt AppImage

## Quellen

- [[Von der leeren Toolbx zur installierten Flatpak-App]] – der Leitfaden, aus dem die älteren Zettel stammen
