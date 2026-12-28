# Übergabe

| | |
|---|---|
| Stand | 2026-12-24 12:57 |
| Von Rechner | bluefin |
| Branch | main @ 854efa3 (gepusht, `origin/main` gleich) |
| Uncommittet | nein – nur diese Datei `HANDOFF.md` ist geändert |
| Chat-Protokoll | keins (auf bluefin gibt es `~/Nextcloud/Documents/Claude Code/chat-protokolle/` nicht) |

## Ziel
Den Zettelkasten `fdoebbelin/Knowledge` (öffentlich, Obsidian/Quartz) pflegen und das private Archiv `Knowledge-Archiv` schrittweise übernehmen. Die Regeln stehen in `AGENTS.md`, der ausführliche Projektstand in `_meta/handoff.md`.

## Erledigt in dieser Session
- 15 Commits von `origin/main` per Fast-Forward geholt (Stand von yoga920 (früher `fedora`) bis `79b6a04`)
- Inbox-Sendung vom 2026-12-16 eingeordnet (10 Notizen, die unversioniert auf bluefin lagen): 11 neue Zettel und der neue Strukturzettel `struktur/Laravel.md`, in `index.md` eingetragen
- Neuer Abschnitt „Umstieg von MySQL“ in `struktur/SQLite.md`; Einträge in „Web und Browser“, „Netzwerk und Freigaben“ (Abschnitt „Andere Rechner erreichen“) und „Git und Dateiablage“ (Abschnitt „Stolpersteine“)
- Die Strato-Notiz ist aufgeteilt; neu ist „Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze“
- Selbst nachgestellt: SQLite-Dezimalwerte und die Grenze von 999 Platzhaltern (SQLite 3.55, Python), `UpdateHostKeys` in `ssh_config(5)` (OpenSSH 10.6). An der Dokumentation geprüft: MDN Mixed Content, Laravel (Middlewares seit 5.4, `except:`-Closures, `decimal`-Regel und -Cast), PHPStan `--memory-limit`
- Inbox-Dateien gelöscht, `_meta/handoff.md` nachgeführt, alles gepusht (`79b6a04..854efa3`); `pruefen.nu`: 0 Fehler, 1 alter Hinweis (p5.js)

## Nächster Schritt
`02-Tech/Linux` Durchgang 3 (Sway/Hyprland/Wayland, 10 Notizen): Vor dem Zerlegungsvorschlag mit dem Eigentümer klären, ob etwas gelayert werden muss und wie weit Hyprland vorkommt. Vorgabe: Auf Sway Atomic wird nichts gelayert. Den Strukturzettel „Sway und Wayland“ gibt es schon. Vorher `nu scripts/migration.nu status <altpfad>` aufrufen.

Weitere offene Punkte:
- Praxistest Passwort-Reset (`passwd -R` auf das startende Deployment, SELinux-Label) an einem Schulungs-PC
- Danach Durchgang 4 (Netzwerk und Dienste) und 5 (Anwendungen, Wine, CUDA, Steam)

## Entscheidungen
- Strato-Notiz geteilt: Der allgemeine SSH-Rat steht in einem eigenen Zettel, denn er gilt für jeden fremden Server (verworfen: eine Sammelnotiz)
- Neuer Strukturzettel „Laravel“ statt einer Verteilung auf bestehende, denn es gab keinen PHP-Bereich. Neue Tags `php`, `php/laravel`, `web/hosting`; `testen` weggelassen
- Chatprotokoll-Verweise entfernt, denn sie nennen den Projektnamen
- Mixed Content berichtigt: Laut MDN werden Bilder auf https hochgestuft, nicht nur mit einer Warnung gezeigt
- Weggelassen: Feldnamen bei `trimStrings(except:)` (in der Dokumentation nicht belegt)

## Sackgassen und Erkenntnisse
- Nicht geprüft, wie geliefert übernommen: Strato-Pfade (`/opt/RZphp85/bin/php-cli`), `old()`/`hasOldInput`. Die Ursache der PHPStan-Meldung „Result is incomplete“ ist nicht dokumentiert; der Zettel kennzeichnet sie als Beobachtung
- `nu -c` lädt `env.nu` nicht, `$env.KNOWLEDGE_ARCHIV` fehlt dort also. Bei Bedarf die Variable mitgeben oder eine interaktive Shell nutzen

## Relevante Dateien
- `AGENTS.md` – Regeln (einzige Quelle)
- `_meta/handoff.md` – ausführlicher Stand, Plan für `02-Tech/Linux`, offene Entscheidungen
- `struktur/Sway und Wayland.md` – Ziel für Durchgang 3
- `_meta/migration.csv`, `scripts/migration.nu` – Migrationsprotokoll

## Nicht in Git
- `Knowledge-Archiv` liegt auf bluefin unter `~/Projekte/Knowledge-Archiv`; ob der Klon aktuell ist, ist ungeklärt (vor dem Migrieren `git fetch`). Auf yoga920 ebenfalls unter `~/Projekte/Knowledge-Archiv`
- Auf bluefin: Nushell 0.115.1, kein Ordner `chat-protokolle` in Nextcloud
- Testdaten nur im flüchtigen Scratchpad, nichts davon wird gebraucht
