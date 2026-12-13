---
id: 202612131303
title: serde lässt unbekannte Felder beim Einlesen stillschweigend weg
type: zettel
tags:
  - rust
  - rust/tauri
created: 2026-12-13
---

Liest Rust mit `serde` JSON in ein `struct`, zählen nur die Felder, die das `struct` kennt. Alles andere wird ohne Fehler und ohne Warnung übergangen. In einer Tauri-App trifft das jeden Aufruf aus dem Frontend:

```rust
#[derive(Serialize, Deserialize)]
struct Karte {
    frage: String,
    antwort: String,
}
```

```js
const karte = { frage: "1 + 1", antwort: "2", gezeigt: 3 };
await invoke("karten_speichern", { karten: [karte] });
```

In der gespeicherten Datei stehen danach nur `frage` und `antwort`. Im Fenster sieht alles richtig aus, solange die App läuft. Erst nach dem nächsten Laden fehlt `gezeigt`.

Ein neues Feld gehört deshalb auf beide Seiten. Damit ältere Dateien ohne das Feld lesbar bleiben, bekommt es einen Standardwert:

```rust
#[serde(default)]
gezeigt: u32,
```

Soll ein unbekanntes Feld stattdessen auffallen, hilft `deny_unknown_fields` über dem `struct`. Dann schlägt das Einlesen mit einer Fehlermeldung fehl.

Geprüft mit Tauri 2: Das dritte Feld war nach dem Speichern weg. `default` und `deny_unknown_fields` sind nach der Dokumentation beschrieben.

## Verbindungen

- [[withGlobalTauri macht Tauri ohne Bundler nutzbar]] – wie das Frontend `invoke` ohne npm-Paket aufruft
- [[Ein Bug ist ein technischer Fehler und ein falsches Bild im Kopf zugleich]] – ohne Fehlermeldung bleibt das falsche Bild lange bestehen
- [[Desktop-Apps mit Tauri]] – Strukturzettel zu diesem Thema

## Quellen

- serde-Dokumentation: [Container attributes](https://serde.rs/container-attrs.html), [Field attributes](https://serde.rs/field-attrs.html)
