---
id: 202612241617
title: Tauri und Vite müssen denselben festen Port verwenden
type: zettel
tags:
  - rust/tauri
created: 2026-12-24
---

Ein Tauri-Projekt mit Vite besteht beim Entwickeln aus zwei Programmen: Vite liefert die Oberfläche über einen lokalen Port, das Tauri-Fenster lädt sie von dort. Der Port steht deshalb an **zwei Stellen**, und beide müssen übereinstimmen:

```json
// src-tauri/tauri.conf.json
"build": { "devUrl": "http://localhost:1420" }
```

```ts
// vite.config.ts
server: { port: 1420, strictPort: true }
```

Den Port bestimmt also das Frontend, Tauri schaut nur dorthin.

## Wozu strictPort

Ist der Port belegt, nimmt Vite sonst einfach den nächsten freien. Das Tauri-Fenster fragt weiter den alten und zeigt nichts oder das Falsche. Mit `strictPort: true` bricht Vite stattdessen ab. Die Fehlermeldung ist hier das bessere Ergebnis, und die Tauri-Dokumentation empfiehlt die Einstellung.

## Wenn der Port belegt ist

Meist läuft noch ein Rest vom letzten Mal. Wer ihn hält, zeigt:

```bash
ss -tlnp | grep 1420
```

Öffnet sich beim Start zusätzlich ein Browser, kommt das nicht von Tauri, sondern von Vite: `server.open` oder `--open` im Startskript.

Geprüft an der Dokumentation von Tauri 2 und Vite, nicht an einem laufenden Projekt.

## Verbindungen

- [[cargo tauri dev lädt auch ein Frontend ohne Bundler von selbst neu]] – der Weg ohne Vite und ohne `devUrl`
- [[Eine Prozessgruppe beendet man mit einem einzigen kill]] – alle Teile des Entwicklungsservers auf einmal beenden
- [[Ein Toolbx-Container benutzt das Netz des Hosts]] – warum derselbe Port auch auf dem Host belegt sein kann
- [[Desktop-Apps mit Tauri]] – Strukturzettel zu diesem Thema

## Quellen

- Tauri-Dokumentation: [Vite](https://v2.tauri.app/start/frontend/vite/)
- Vite-Dokumentation: [Server Options](https://vite.dev/config/server-options.html)
