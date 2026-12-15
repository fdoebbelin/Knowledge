# Übergabe

| | |
|---|---|
| Stand | 2026-12-15 14:13 |
| Von Rechner | fedora |
| Branch | main @ 4e6f756 (gepusht, `origin/main` gleich) |
| Uncommittet | nein – nur diese Datei `HANDOFF.md` ist neu |

## Ziel
Zettelkasten `fdoebbelin/Knowledge` (öffentlich, Obsidian/Quartz) pflegen. In dieser Session wurde die Inbox geleert: 7 Notizen vom 2026-12-15 (aus der VivoBook-Erfassung) in Zettel und Strukturzettel eingeordnet. Regeln stehen in `AGENTS.md`, der ausführliche Projektstand in `_meta/handoff.md`.

## Erledigt in dieser Session
- 5 neue Zettel in `zettel/`: „Auf einem deutschen System findet grep die englischen Feldnamen nicht“, „Eine UEFI-VM braucht eine eigene, beschreibbare Kopie von OVMF_VARS.fd“, „Monitornamen in Sway und kanshi enthalten die Seriennummer“, „podman build holt ein neueres Basis-Image nur mit --pull“, „toolbox run führt jeden Befehl über eine Login-bash aus“
- Umbenannt: „grep -m1 am Ende einer Pipe lässt curl abbrechen“ → „Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern“ (alter Titel in `aliases`, alle Links nachgezogen, Inhalt um `grep -q`, Status 141, SC2337 ergänzt)
- Ergänzt: „Eine ausgebaute Windows-SSD …“ (Schutzprüfung), „OVMF-Code und OVMF-Variablen …“ (Link), „Rust-Toolchains lassen sich je Container trennen“ (Variablen vor rustup-Installation setzen), „Toolbx übernimmt die Login-Shell vom Host“
- Strukturzettel: neuer Abschnitt „Ausgaben in Skripten auswerten“ in `struktur/Shell und Terminal.md`; Einträge in KVM, Sway und Wayland, Virtualisierung und Container, Entwickeln auf Fedora Atomic; `index.md`-Beschreibung angepasst
- 7 Inbox-Dateien gelöscht (waren unversioniert, keine Git-Spur)
- `_meta/handoff.md` nachgeführt, alles gepusht (`022f785..4e6f756`), `pruefen.nu`: 0 Fehler, 1 alter Hinweis (p5.js)
- `~/.bashrc` auf diesem Rechner geändert (siehe „Nicht in Git“)

## Nächster Schritt
Auf dem neuen Rechner zuerst `git pull` (`pull.ff only` ist gesetzt), dann prüfen, ob die dortige `~/.bashrc` im Toolbx-Container ebenfalls per `exec` zu nu wechselt; falls ja, vor die Bedingung `[[ $- == *i* ]] &&` setzen, sonst scheitert jedes `toolbox run` ohne Terminal (auch Agenten-Befehle).

Weitere offene Punkte (Details in `_meta/handoff.md`):
- Pause für die Windows-Rettung gilt weiter, bis der Eigentümer die Chatprotokolle für vollständig erklärt
- Danach `02-Tech/Linux` fortsetzen (Durchgang 3 Sway/Hyprland/Wayland)
- Optional: Die reine Dateiverschiebung der Umbenennung steckt versehentlich in `e93834f` statt in `00c0705` – bereits gepusht, daher nicht mehr umschreiben

## Entscheidungen
- Doppelte Gedanken ergänzt statt neu angelegt (grep -q/pipefail, Rust je Container) – Regel „ergänzen statt doppeln“ (verworfen: eigene Zettel je Notiz)
- Ursache der toolbox-Notiz berichtigt – nachgestellt: `toolbox --log-level debug run` zeigt `capsh --caps= -- --login -c …`, also immer bash; die Login-Shell aus passwd ist egal (verworfen: Erklärung „Login-Shell Nushell“ aus der Lieferung)
- Verweise auf Chatprotokolle entfernt – Protokolle sind nicht öffentlich

## Sackgassen und Erkenntnisse
- `free` gibt bei `LANG=de_DE.UTF-8` englische Spaltennamen aus (`df`, `date` sind übersetzt) – aus dem Zettel gestrichen
- shellcheck 0.12 meldet SC2337 nur mit `-o all`
- Label `org.opencontainers.image.version` des Sway-Atomic-Images nicht geprüft (Abruf blockiert), daher weggelassen
- `git mv` merkt die Umbenennung sofort vor; ein späteres `git commit` ohne Pfade nimmt sie mit

## Relevante Dateien
- `AGENTS.md` – Regeln für Agenten (einzige Quelle)
- `_meta/handoff.md` – ausführlicher Projektstand und offene Entscheidungen
- `struktur/Shell und Terminal.md`, `struktur/Entwickeln auf Fedora Atomic.md` – zuletzt geändert
- `scripts/pruefen.nu`, `scripts/neu.nu` – Prüfung und Anlegen neuer Zettel

## Nicht in Git
- `~/.bashrc` auf `fedora`: Zeile 32 prüft jetzt `[[ $- == *i* ]]` vor dem Wechsel zu nu im Container; auf anderen Rechnern ungeklärt. Sicherung des alten Stands nur unter `/tmp/claude-1000/s/447634271184/scratchpad/bashrc.vorher` (flüchtig). Ob `toolbox enter` danach noch zu nu wechselt, ist ungeklärt (nicht getestet)
- `KNOWLEDGE_ARCHIV` steht nur in `~/.config/nushell/env.nu`; aus bash mitgeben
- Toolbx-Container `tauri-dev` wurde zum Testen gestartet und wieder gestoppt
