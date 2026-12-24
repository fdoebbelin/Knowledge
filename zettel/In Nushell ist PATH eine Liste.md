---
id: 202611262031
title: In Nushell ist PATH eine Liste
type: zettel
tags:
  - shell/nushell
created: 2026-11-26
herkunft: 04-Languages/Rust/Tauri/Von der leeren Toolbx zur installierten Flatpak-App.md
---

In bash ist `PATH` ein Text, dessen Einträge durch Doppelpunkte getrennt sind. Erweitert wird er durch Zusammensetzen: `PATH="$neu:$PATH"`. Nushell wandelt `PATH` beim Start in eine Liste um. Dort erweitert man ihn mit Listenbefehlen:

```nu
$env.PATH = ($env.PATH | prepend ($env.HOME | path join ".local/bin"))
$env.PATH | where $it =~ "cargo"      # Einträge durchsuchen
```

`prepend` stellt den Eintrag an den Anfang, `append` ans Ende. Eine String-Verkettung wie in bash führt hier zu einem Fehler oder einem kaputten Eintrag. Doppelte Einträge entfernt `uniq`. Beide Befehle nehmen auch eine Liste mit mehreren Ordnern an.

Kürzer geht es mit der Standardbibliothek. `path add` stellt voran, mit `--append` hängt es an:

```nu
use std/util "path add"
path add "~/.local/bin" "~/go/bin"
```

Die Tilde löst `path add` sofort auf. Bei `prepend "~/…"` bleibt sie zunächst in der Liste stehen. Externe Programme bekommen trotzdem den vollständigen Pfad, weil Nushell ihn bei der Übergabe auflöst (geprüft mit 0.115.1).

Externe Programme sehen davon nichts: Beim Aufruf setzt Nushell die Liste wieder zum üblichen Text zusammen. Die Umwandlung übernimmt `$env.ENV_CONVERSIONS`. Dauerhaft gehört die Erweiterung in `$nu.env-path`.

## Verbindungen

- [[Rust-Toolchains lassen sich je Container trennen]] – ein Anwendungsfall: das `bin`-Verzeichnis je Container voranstellen
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – noch ein Fall, in dem Nushell strukturierte Daten statt Text liefert
- [[Entwickeln auf Fedora Atomic]] – Strukturzettel zu diesem Thema
- [[In Anführungszeichen ist die Tilde kein Home-Verzeichnis]] – wo Nushell die Tilde sonst auflöst und wo nicht

## Quellen

- [[Von der leeren Toolbx zur installierten Flatpak-App]]
