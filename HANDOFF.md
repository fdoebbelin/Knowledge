# Übergabe

| | |
|---|---|
| Stand | 2026-12-16 11:34 |
| Von Rechner | fedora |
| Branch | main @ 76426d8 (gepusht, `origin/main` gleich) |
| Uncommittet | nein – nur diese Datei `HANDOFF.md` ist geändert |
| Chat-Protokoll | keins zu dieser Sitzung (`2026-12-16 Zweiter Monitor Yoga kanshi.md` in `eingang/` ist nur die Quelle der kanshi-Zettel) |

## Ziel
Zettelkasten `fdoebbelin/Knowledge` (öffentlich, Obsidian/Quartz) pflegen und das private Archiv `Knowledge-Archiv` schrittweise übernehmen. Regeln stehen in `AGENTS.md`, der ausführliche Projektstand in `_meta/handoff.md`.

## Erledigt in dieser Session
- Inbox-Sendung vom 2026-12-16: 12 neue Zettel (Sway/kanshi, Toolbx/Homebrew, Lader, tempfile, Ruff, clap, Obsidian), neue Abschnitte „Monitore“, „Werkzeuge und Fallstricke“, „Kommandozeilenwerkzeuge bauen“
- Windows-Rettung (Pause aufgehoben): neuer Strukturzettel „Windows nach gescheiterter Linux-Installation zurückholen“, 12 neue Zettel, 6 ergänzt; Anhänge in `_resources/` (4 PDFs, `uefi-pruefung.sh`, `gpt-rekonstruktion.sh`, `winpe-vm.nu`)
- Passwort-Reset: 3 Zettel, nur Fedora-Weg, Reset-Zettel `status: entwurf`; Abschnitt „Zugang verloren“ in „Booten, UEFI und Rettung“
- `migration.csv`: UEFI-Boot/01, Protokoll 21.10., 13-winpe, Passwort-Reset auf `teilweise`
- `AGENTS.md`: Inbox-Dateien nach erfolgreicher Übernahme immer löschen
- `_meta/handoff.md`: Merker, wann `Knowledge-Archiv` gelöscht werden darf (4 Bedingungen)
- Inbox geleert, alles gepusht (`2a2448b..76426d8`), `pruefen.nu`: 0 Fehler, 1 alter Hinweis (p5.js)

## Nächster Schritt
`02-Tech/Linux` Durchgang 3 (Sway/Hyprland/Wayland, 10 Notizen): Vor dem Zerlegungsvorschlag mit dem Eigentümer Layering und Hyprland-Bezug klären (Vorgabe: auf Sway Atomic nichts layern). Strukturzettel „Sway und Wayland“ existiert schon.

Weitere offene Punkte:
- Praxistest Passwort-Reset (`passwd -R` aufs startende Deployment, SELinux-Label) an einem Schulungs-PC
- Umbau Legacy → UEFI ist noch auf keinem PC durchgeführt; Zettel bleibt Entwurf
- Danach Durchgang 4 (Netzwerk und Dienste) und 5 (Anwendungen, Wine, CUDA, Steam)

## Entscheidungen
- Arbeitsblätter: nur die 4 allgemeinen PDFs veröffentlicht – PC-Varianten enthalten Teile von Disk-IDs (verworfen: alle 6)
- `winpe-vm.nu`: Laufwerk und Disk-ID als Pflichtangaben statt fester Vorgabe – keine Kennung im öffentlichen Repo, kein versehentliches `/dev/sda`
- Passwort-Reset nur für Fedora (verworfen: CachyOS/`arch-chroot` aus der Altnotiz)
- Inbox nach Übernahme ohne Rückfrage löschen (Regel in `AGENTS.md`)

## Sackgassen und Erkenntnisse
- Liegen unversionierte Dateien mit Links ins Leere in `inbox/`, scheitert der Pre-Commit-Hook: Index-Kopie (`git checkout-index -a --prefix=…`) prüfen, dann `--no-verify`. Mit leerer Inbox entfällt das
- Dateilisten aus `git status`/`ls-files` maskieren Umlaute – zum Kopieren `rsync --exclude '/inbox/*'` nehmen
- Arch-Wiki weist automatische Abrufe ab (Anubis); `bcfg`-Zettel daher als ungeprüft markiert
- Altnotiz falsch: `chattr -i` gilt laut Kernel-Doku nur für Nicht-Standardvariablen, nicht für `Boot####`
- GPT-Rekonstruktion lässt sich ohne Root an einer Abbilddatei testen (`sfdisk`, `mkfs.vfat -h`, `mkntfs -F -p`, Shims für `sudo` und `blockdev`)
- kanshi 1.9: erstes passendes Profil gewinnt, nach Fehler kein zweites – nur per Test belegt, nicht in der Handbuchseite

## Relevante Dateien
- `AGENTS.md` – Regeln (einzige Quelle)
- `_meta/handoff.md` – ausführlicher Stand, Plan für `02-Tech/Linux`, offene Entscheidungen
- `struktur/Sway und Wayland.md` – Ziel für Durchgang 3
- `_meta/migration.csv`, `scripts/migration.nu` – Migrationsprotokoll

## Nicht in Git
- `Knowledge-Archiv` liegt auf fedora unter `~/Projekte/Knowledge-Archiv` (Stand `bdd3689`, `origin/main` gleich); `KNOWLEDGE_ARCHIV` steht nur in `~/.config/nushell/env.nu`, aus bash mitgeben
- `~/.bashrc` auf fedora enthält keinen Wechsel zu nu mehr (weder mit noch ohne `[[ $- == *i* ]]`); Ursache ungeklärt
- Testabbilder nur im flüchtigen Scratchpad, nichts davon wird gebraucht
