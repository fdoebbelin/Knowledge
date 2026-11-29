# Übergabe

| | |
|---|---|
| Stand | 2026-11-29 |
| Branch | main |

## Stand

Website läuft unter <https://fdoebbelin.github.io/Knowledge/>. Kurse aus `01-Courses` größtenteils herausgelöst; `02-Tech/AI` in 4 Durchgängen bearbeitet, eine Notiz ist noch offen (Simanowski). Es wird auf zwei Rechnern gearbeitet: **vor Sitzungsbeginn `git pull`** (`pull.ff only` ist gesetzt).

## Erledigt

- `einrichtung.md` Schritt 4: Hinweis auf das gescheiterte erste Pages-Deployment
- Schritt 5 für zwei Kurse: `fdoebbelin/Tauri-Kompaktkurs` und `fdoebbelin/Tauri-Kurs`, beide **privat**; ihre Quellen tragen `draft: true`
- Leitfaden im Wortlaut als Anhang in `fdoebbelin/Tauri-Kurs`
- `migration.nu`: Ordnereinträge decken alle Dateien darunter ab
- Schritt 5 für Python-Basics: `fdoebbelin/Python-Basics` (privat), Quelle „Python-Grundlagenkurs in 20 Modulen“ mit `draft: true`
- Schritt 5 für Python-OOP: `fdoebbelin/Python-OOP` (privat), Quelle „Python-Aufbaukurs zu OOP, Debugging und Testing“ mit `draft: true`, gegenseitig mit dem Grundlagenkurs verlinkt
- Schritt 5 für Programming-Basics: `fdoebbelin/Programming-Basics` (privat), Quelle „Einführung in die Programmierung mit Python und Thonny“ mit `draft: true`
- CS-Basics war kein Kurs, sondern eine Notizsammlung: als 11 Zettel, 2 Quellen und Strukturzettel „Grundlagen der Informatik“ migriert, kein eigenes Repo
- JavaScript-STEM war kein eigener Kurs, sondern Kopien von danweiner/learning-p5-js (ohne Lizenz) und javascript.info: 7 Zettel, 3 Quellen, neuer Strukturzettel „Programmieren lernen“, Ergebnis `teilweise`. Auf einem zweiten Rechner entstand parallel nach dessen Gliederung der **eigene Kurs** `fdoebbelin/p5-Kreativ-Programmieren` (privat; 12 Lektionen als Jupytext-Markdown mit Zellmagie `%%p5`, Prüfskript mit headless Firefox), Quelle „Kreatives Programmieren mit p5.js“ mit `draft: true`
- Parallelarbeit zweier Rechner per Merge zusammengeführt: doppelte Quelle „Learning p5.js – Lernjournal zu Learning Processing“ ist jetzt Alias von „…Notizen zu Learning Processing“, beide `pruefen`-Fixes behalten (lib.nu: Punkt mitten im Titel, pruefen.nu: Titel, der auf „.js“ endet). `pull.ff only` gesetzt – vor jeder Sitzung `git pull`
- `02-Tech/AI` Durchgang 1 (lokale Modelle: LLM-Basics teilweise, LM-Studio, Ollama, Foundry Local, Nexa SDK, GPT4ALL): 5 Zettel im Abschnitt „Lokale Modelle“ von „Künstliche Intelligenz“; Installationsanleitungen und Modelllisten verworfen
- `02-Tech/AI` Durchgang 2 (Coding-Agenten): 4 Zettel im Abschnitt „Coding-Agenten“, Quelle „Claude-Hilfe – Nutzungs- und Längengrenzen“; Antigravity, Tampermonkey, Le Chat, n8n, LSP-AI, IOPaint und übrige Claude-Code-Notizen verworfen
- `pruefen.nu`: Punkt im Titel (p5.js) gilt nicht mehr als Dateiendung
- Schritt 5 für PythonAugmentedDevelopment: `fdoebbelin/PythonAugmentedDevelopment` (privat), Quelle „Python-Lehrgang im Zeitalter generativer KI“ mit `draft: true`. `Programming/` ist damit abgeschlossen
- Training: nur zettelfähiges Wissen übernommen (kein Repo): 6 Zettel, Strukturzettel „Web und Browser“; Military und BFD-Programs `teilweise`, Teilnehmerdatei `verworfen`. Vereinbart: für KI-Recherchen keine Quelle, nur `herkunft`
- Office-Basics und Office-Short zu `fdoebbelin/Office-365` (privat) zusammengeführt: Grundkurs (12 Blöcke) + Aufbaumodule Word, Excel, Verknüpfung, Szenario Haus Lichtblick, Microsoft 365 mit neuem Outlook, Copilot als Ausblick; PDFs entfernt. Quelle „Microsoft 365 im Facility Management – Grundkurs und Aufbaumodule“ mit `draft: true`; `herkunft` darf jetzt eine Liste sein
- Office-365 wird in seinem eigenen Projekt weiterbearbeitet und ist jetzt **absichtlich öffentlich** (ab 2026-11-30 über GitHub Pages im Coaching: <https://fdoebbelin.github.io/Office-365/>). Die Quelle hat kein `draft: true` mehr
- `01-Courses/AI` (KI-generierter Halbtags-Workshop „Agentische KI“, Modul 2 des BFD-Orientierungsseminars): 7 Zettel zu Agenten und ihrer Absicherung, neuer Strukturzettel „Künstliche Intelligenz“; kein Repo, keine Quelle, Ergebnis `teilweise`
- Erste Sendung aus `00-Poststelle` verarbeitet (Inbox ist leer): 10 Zettel, Quelle „Anleitung zum Aufbau einer Poststelle für Projektdateien“, neuer Strukturzettel „Git und Dateiablage“. Volltext liegt in `00-Poststelle/docs/anleitung/` (Commit `1d1b579`, noch nicht gepusht)
- `lib.nu`, `pruefen.nu`: Glob-Muster liefen unter Windows nicht (Backslashes), neue Funktion `muster`
- GitHub CLI: `02-Tech/Git/Arbeitsblatt-GitHub-CLI-gh.md` übernommen (4 Zettel), dazu 1 Zettel aus der Poststellen-Anleitung; neuer Abschnitt „GitHub auf der Kommandozeile“ in „Git und Dateiablage“. Kernfunktionen mit den Hilfetexten von `gh` 2.98.0 abgeglichen, Fehlermeldungen nicht nachgestellt
- `02-Tech/AI` Durchgang 3 (OpenClaw): 6 Zettel, 2 Quellen (Golem, IT-Administrator), Ergebnis `teilweise`. Aussagen zu OpenClaw an dessen Dokumentation geprüft (Stand 2026-11-28, über zusammenfassende Seitenabrufe). Die KI-Texte im Ordner sind teils falsch oder veraltet. Golem war nur als Cookie-Abfrage abrufbar; die Quelle beruht auf der Kopie im Archiv
- `02-Tech/AI` Durchgang 4 (Programmieren mit KI): 6 Zettel (3 in „Künstliche Intelligenz“, 3 in „Programmieren lernen“), 3 Quellen (METR; Circuit-Tracing und DeepSeek-Vergleich als Entwurf). METR, Vibe Coding und Circuit-Tracing an Webseiten geprüft (zusammenfassende Seitenabrufe); METR nennt die Studie von 2025 inzwischen veraltet. Karpathys genaues Datum und die Herkunft von „Agentic Engineering“ nicht belegt und weggelassen. Die Perplexity-Clippings sind KI-Zusammenfassungen und keine Quellen
- Schritt 5 für Projektmanagement: `fdoebbelin/Projektmanagement` (privat, 144 Dateien), Quelle „Projektmanagement-Kurs mit YouTrack und AP1-Vorbereitung“ mit `draft: true`. `alt/` und `_WICHTIG_/` auch aus der Historie des Kurs-Repos entfernt; die übrige Historie per Mustersuche auf Zugangsdaten geprüft
- Schritt 5 für FreeCAD: `fdoebbelin/FreeCAD-Kurs` (privat, 328 Dateien inkl. neuer `LIZENZEN.md`), Quelle „FreeCAD-Kurse zu Grundlagen und Innenarchitektur“ mit `draft: true`. Von 300 Anhängen nennen 204 eine Lizenz in den Metadaten, 96 nicht. Die früher gemeldeten drei fehlenden Bilder sind nur Syntaxbeispiele im Text
- Schritt 5 für die Datenbankkurse: `fdoebbelin/Datenbanken-SQL` (privat, 58 Dateien, Ordner `SQL-Course` und `Database-Intro`; KI-Recherchen auch aus der Historie entfernt), Quelle „Datenbanken und SQL – Einführungskurse“ mit `draft: true`
- `02-Tech/Git` abgeschlossen: 10 Zettel (neuer Abschnitt „Branches und Remotes“ in „Git und Dateiablage“), Quelle „Atlassian – Git-Workflows im Vergleich“; 4 Altnotizen verworfen. Der E-Mail-Versand aus dem Server-Skript ist auf Entscheidung des Eigentümers weggelassen. Git-Abläufe an der Dokumentation von Git 2.56 geprüft und lokal mit einem Bare-Repository durchgespielt (nicht über SSH), SSH-Konfiguration mit `ssh -G`, GitHub- und nvie-Aussagen über zusammenfassende Seitenabrufe. Der Artikeltext bei Atlassian war nicht abrufbar; die Quelle beruht auf der Kopie im Archiv
- `02-Tech/Virtualization` Durchgang 1 (Übersichten, `Docker`, `Toolbx`; 8 Notizen): 13 Zettel, neuer Strukturzettel „Virtualisierung und Container“; 6 `teilweise`, 2 verworfen. Die zwei Übersichten sind KI-Recherchen (keine Quelle). An Dokumentation geprüft über zusammenfassende Seitenabrufe, nichts mit Docker, Podman oder bootc selbst ausgeführt
- `02-Tech/Virtualization` Durchgang 2 (`Podman`, CachyOS-Leitfaden; 10 Notizen): 11 Zettel, 2 Zettel ergänzt, Abschnitte „Mit Podman arbeiten“ und „Container als Dienste“; 2 `teilweise`, 8 verworfen (Windows/WSL2; die drei Skriptnotizen nur überflogen). An Dokumentation geprüft über Seitenabrufe, nichts ausgeführt. Die Fedora-Dokumentation weist automatische Abrufe ab: Ob Podman auf **Sway** Atomic vorinstalliert ist, ist nicht belegt (nur Silverblue und CoreOS laut podman.io), SELinux auf Fedora ebenfalls nicht eigens geprüft. Die Warnungen zu `:z`/`:Z` beruhen auf einer Zusammenfassung der Seite, nicht auf deren Wortlaut
- `02-Tech/Virtualization` Durchgang 3 (`KVM-QEMU`; 9 Notizen): 10 Zettel, neuer Strukturzettel „Virtuelle Maschinen mit KVM“; 5 `teilweise`, 4 verworfen. virtiofs steht mit `status: entwurf` drin (laut Altnotiz nie live erprobt). Beobachtungen aus den Praxisnotizen sind im Text als solche mit System und Datum gekennzeichnet. An Dokumentation geprüft über Seitenabrufe, nichts ausgeführt. Nicht belegt: Pfad des swtpm-Zustands, `INACCESSIBLE_BOOT_DEVICE` beim Buswechsel, Unverträglichkeit von 2M- und 4M-OVMF (jeweils Beobachtung bzw. Altnotiz)
- `02-Tech/Virtualization` Durchgang 4 (Incus): auf Entscheidung des Eigentümers **ganz verworfen**. Ein angepasster Stand (9 Zettel, Strukturzettel) war lokal committet (`034a0ee`) und wurde vor dem Push per `git revert` zurückgenommen. **Damit ist `02-Tech/Virtualization` abgeschlossen** (28 Notizen, laut `migration.csv` keine offen)
- `02-Tech/Linux` Durchgang 1 (Boot, UEFI, Rettung; 10 Notizen): 10 Zettel, neuer Strukturzettel „Booten, UEFI und Rettung“; 6 `teilweise`, 4 verworfen. Der Zettel zum Umbau von Legacy auf UEFI hat `status: entwurf` (laut Altnotiz nicht auf echter Hardware durchgeführt). An Dokumentation geprüft über Seitenabrufe, nichts ausgeführt. UEFI-Spezifikation und smartmontools-Wiki wiesen den Abruf ab; stattdessen Handbuchseiten. `-N` bei ddrescue gegenüber der Altnotiz berichtigt. Restplan: 2 Atomic-System und Arbeitsplatz (13), 3 Sway/Hyprland/Wayland (10), 4 Netzwerk und Dienste (10), 5 Anwendungen, Wine, CUDA, Steam (16)
- `02-Tech/Linux` Durchgang 2 (Fedora-Atomic-System und Arbeitsplatz; 13 Notizen): 12 Zettel, neuer Strukturzettel „Linux-Systemverwaltung“, „Entwickeln auf Fedora Atomic“ und „Git und Dateiablage“ ergänzt; 7 `teilweise`, 6 verworfen (darunter Login-Manager und GUI-Toolkit wegen Paketinstallation). Sway-`config.d`-Rangfolge aus dem Repository `sway-config-fedora` belegt. Nushell-Interpolation lokal mit 0.116.1 getestet; das Beispiel der Altnotiz (und mein erster Entwurf) war falsch. Ebenso berichtigt: Für Pfad-Instanzen gehört in die Unit `%f`, nicht `%I` wie in der Altnotiz (die Pfad-Maskierung entfernt den führenden `/`); der Timer ist nicht ausprobiert. Sonst an Dokumentation geprüft, auf Fedora nichts ausgeführt

## Nächster Schritt

**Pause (2026-11-29), auf Wunsch des Eigentümers, bis alle Chatprotokolle zur Windows-Rettung beisammen sind.**

Anlass: Nach einer gescheiterten Linux-Installation war eine Windows-Installation verschwunden, im schlimmsten Fall mit zerstörter Partitionstabelle. Der Eigentümer möchte **auch die bisher weggelassenen Teile** zur Boot- und Windows-Rettung übernommen haben, zusammen mit dem Wissen aus den Protokollen.

- **Plan:** neuer Strukturzettel als Rettungspfad (Arbeitstitel „Windows nach gescheiterter Linux-Installation zurückholen“): nichts mehr schreiben und Abbild sichern → Partitionstabelle prüfen und ggf. wiederherstellen → Bootmodus → ESP und Startdateien → Booteintrag (`efibootmgr`, Firmware-Setup, UEFI-Shell) → in einer VM eingrenzen → Windows-Bootmanager neu aufbauen. Vorhandene Zettel weiterverwenden.
- **Aus dem Archiv nachzuholen:** Firmware-Setup, UEFI-Shell `bcfg`, Fehlerbilder, `bcdedit`/`bcdboot` aus `UEFI-Boot/01-…`; Sitzungsprotokoll vom 21.10. (bisher `verworfen`) und `13-winpe-rettungs-vm`. Tasten und Menüs je Hersteller diesmal aufnehmen, Unbelegtes als „aus eigener Notiz, nicht geprüft“ kennzeichnen.
- **Fehlt im Archiv:** nach Stichwortsuche keine Anleitung zur Wiederherstellung einer Partitionstabelle – nur aus den Protokollen, **nichts erfinden**.
- **Offen:** Soll auch „Passwort-Reset über Live-System“ (CachyOS/Arch, verworfen) zurückkommen?
- **Zerlegung erst vorschlagen**, wenn der Eigentümer sagt, dass die Protokolle vollständig sind.

**Chatprotokolle nicht committen:** Das Repository ist öffentlich, und `inbox/` wird nicht von Git ignoriert. Auf dem Windows-Rechner liegt ein erstes Protokoll **unversioniert** in `inbox/`; es ist ungelesen und absichtlich **nicht** gepusht. Auf einem anderen System kommt es nur über einen nicht öffentlichen Weg an. Protokolle gehören in einen Ordner außerhalb des Repositorys. Vor dem Lesen Zugangsdaten entfernen lassen; `git add` nie mit `-A` oder ganz `inbox/`.

**Danach `02-Tech/Linux` fortsetzen:** Durchgang 3 Sway/Hyprland/Wayland (10), 4 Netzwerk und Dienste (10), 5 Anwendungen, Wine, CUDA, Steam (16). Vor dem Vorschlag Layering und Hyprland-Bezug ansprechen.

**Auf einem anderen System:** `git pull`; Archiv-Klon holen bzw. aktualisieren und `KNOWLEDGE_ARCHIV` mitgeben; Nushell ab 0.114. Das Gedächtnis von Claude Code und das Hilfsskript zum maskierten Lesen liegen nur auf dem Windows-Rechner – die Vorgaben stehen hier. Maskiertes Lesen heißt: jede Zeile, die auf Muster für Passwörter, Schlüssel, Tokens oder Anmeldedaten passt, **ganz** ersetzen, bei umbrochenen Befehlen auch die Folgezeile.

**Vorgaben des Eigentümers für Fedora Sway Atomic:** CachyOS-Leitfäden anpassen oder weglassen. **Im Standardablauf wird nichts gelayert** – nichts übernehmen, dessen üblicher Weg `rpm-ostree install` voraussetzt, und das schon vor dem Zerlegungsvorschlag ansprechen.

**Offen zu dieser Vorgabe:** Bei den KVM-Zetteln und bei „Compose-Dateien laufen auch mit Podman“ ist nicht geprüft, ob die nötigen Werkzeuge (QEMU/libvirt/virt-manager, ein Compose-Programm) auf Sway Atomic ohne Layering vorhanden sind. Die Zettel enthalten keine Installationsanweisung. **Befund aus `02-Tech/Linux`:** Laut Sitzungsnotiz vom 21.10. und `13-winpe-rettungs-vm` wurde auf Sway Atomic `qemu-kvm edk2-ovmf` per `rpm-ostree install --apply-live` gelayert; der Zettel „Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen“ braucht dort also vermutlich Layering. **Entschieden (2026-11-29):** Laut `rpm -q` des Eigentümers ist keines der Pakete `qemu-kvm edk2-ovmf libvirt-daemon virt-install virt-manager` vorhanden. Für das Beispiel wird **ausnahmsweise** gelayert; der SSD-Zettel nennt den Befehl und das Entfernen, der KVM-Strukturzettel den Befund. Die übrigen KVM-Zettel bleiben. Compose ist ebenfalls entschieden: **Standard ist Quadlet** (mit Pod oder eigenem Netzwerk), Compose nur für vorhandene Compose-Dateien; ein Compose-Programm wird nicht vorausgesetzt. Zettel und Lesepfad sind entsprechend eingeordnet.

**Praxistest offen:** Die Zettel aus `02-Tech/Virtualization` sind an Dokumentation geprüft, aber nicht auf Fedora ausgeführt – zuerst der virtiofs-Entwurf sowie Quadlet, Pod, `:Z` und der QEMU-Befehl zur SSD-Prüfung (echtes Laufwerk, Vorsicht).

**Beim Migrieren:** Vor dem Lesen nach Zugangsdaten suchen und **jede verdächtige Zeile vollständig maskieren** – das Maskieren einzelner Werte hat bei `02-Tech/Git` versagt.

**Vor dem Migrieren prüfen, ob der lokale Archiv-Klon aktuell ist** (`git fetch`, dann Vergleich mit `origin/main`). Auf dem Windows-Rechner lag er am 2026-11-28 31 Commits zurück, weil `git fetch` über SSH scheiterte; er ist jetzt auf HTTPS umgestellt und auf Stand `bdd3689`. Die an diesem Tag vorher aus dem alten Stand übernommenen Notizen unterscheiden sich, soweit geprüft, nur in entfernten Wikilinks, Linklisten und Formatierung. Neuere Inhalte in anderen Bereichen (z. B. `02-Tech/AI/OpenCode`, Helix) sind beim Weitermigrieren zu beachten.

**`01-Courses` ist abgeschlossen:** Am 2026-11-29 gegen `migration.csv` abgeglichen, von 707 versionierten Markdown-Dateien ist keine offen (zuletzt verworfen: das Aufgabenblatt zum IT-Arbeitsplatz mit europäischer Hard- und Software). Als Nächstes die übrigen Bereiche des Archivs; welcher zuerst, ist noch nicht entschieden (`migration.nu offen` läuft unter Windows nicht, siehe unten).

Zum Abschluss: `STEM-Intro` ist `verworfen`, weil `fdoebbelin/MINTlab` (öffentlich, im Unterricht genutzt) die Weiterführung ist (Quelle ohne `draft`; ein wörtlicher Zeilenabgleich fand nur 2 von 79 Dateien nahezu vollständig wieder, das Material bleibt im Archiv). `UML-Basics`: 3 Zettel mit neuem Strukturzettel „Software modellieren mit UML“, an der OMG-Spezifikation 2.5.1 geprüft, `teilweise`; die PlantUML-Beispiele sind nicht gerendert getestet. `Civil 3D`, `SQL-Tools` und drei Einzeldateien sind `verworfen`.

Hinweis für Agenten: `git filter-repo` ist nicht installiert, `uvx git-filter-repo` funktioniert. Befehlsketten mit `set -o pipefail`, sonst läuft `gh repo create` nach einem Fehler weiter.

Hinweis für Agenten: `migration.nu eintragen` verlangt, dass eine Notiz `herkunft` **exakt** auf den eingetragenen Pfad setzt (Ordner ≠ Datei darin); sonst Abbruch „Keine Notiz trägt diese herkunft“.

Hinweis für Agenten: `KNOWLEDGE_ARCHIV` steht nur in `~/.config/nushell/env.nu`, die `nu scripts/…` nicht lädt. Aus bash heraus mitgeben: `KNOWLEDGE_ARCHIV=$HOME/Projekte/Knowledge-Archiv nu scripts/migration.nu …`

## Offene Entscheidungen

- `migration.nu offen <Unterordner>` bricht unter Windows mit `failed to parse glob expression` ab (Zeile 79), mit `\` wie mit `/` in `KNOWLEDGE_ARCHIV`; Ursache nicht untersucht. `status` und `eintragen` liefen für eine einzelne Datei. Pfadtrenner beim Vergleich mit `migration.csv` bei `offen` noch prüfen.
- Poststelle: Der Skill `zustellen` vergleicht mit `git hash-object` ohne `--no-filters`. Bei Dateien mit CRLF prüfen, ob das Fehlalarme gibt (ungetestet).
- Kurs-Repos sichten und öffentlich schalten? Dann `draft: true` aus den Kursquellen nehmen. Zu prüfen vor allem `Training/Military`, `Training/BFD-Programs`.
- MINTlab: Das README nennt Mathematik, im Inhaltsverzeichnis gibt es nur Informatik, Physik und CAD; im README steht ein Überbleibsel „[file:23]“; eine Lizenzdatei fehlt.
- Projektmanagement-Repo vor dem Veröffentlichen sichten: Drei Dateien nennen im Frontmatter fremde Quellen (zwei Seiten der JetBrains-Dokumentation, eine Seite des IPH Hannover, mit Bildern); einige Dateien unter `Aufgaben` sehen nach fremdem Lehr- oder Prüfungsmaterial aus; die YouTrack-Installationsnotiz enthält ein Einrichtungs-Token einer lokalen Instanz. Eine README gibt es nicht.
- FreeCAD-Repo vor dem Veröffentlichen: Lizenzen laut `LIZENZEN.md` beim FreeCAD-Projekt klären (96 Anhänge ohne Angabe, einige mit CC BY-SA oder mehreren Angaben) und Lizenztexte ergänzen. Eine README gibt es nicht.
- Datenbankkurse: Die Gliederungen reichen weiter als das Material (Einführung: Module 5–7 ohne eigene Dateien; SQL: u. a. Transaktionen, Indizes, Abschlussprojekt). Ergänzen? Eine README gibt es nicht.
- Vor dem Weiterarbeiten am Archiv: Bei der Bestandsaufnahme am 2026-11-28 gab es weitere Funde, die dafür sprechen, es bald auf privat zu stellen (Details bewusst nicht hier).
- Tauri-Kompaktkurs verlinkt per Wikilink noch auf `[[00 Kurskonzept Tauri]]` und den Leitfaden, die jetzt im Repo Tauri-Kurs liegen: durch URLs ersetzen?
- Der Leitfaden im Tauri-Kurs behauptet, Nushell kenne kein Variablen-Präfix – dort korrigieren.
- Wiederverwendbares Wissen aus den Kursen als Zettel übernehmen (z. B. Python-Basics: Closures, Dekoratoren, Git Flow vs. GitHub Flow) – eigener Durchgang.
- Python-OOP vor dem Veröffentlichen sichten: Projektdateien tragen Vornamen von Teilnehmern (M21 02–04), M37–M39 fehlen, Datei „teile den folgenden Code richtig auf und gib Komme.md“ (`.pylintrc`, gehört wohl zu M40) umbenennen.
- Simanowski, *Sprachmaschinen* (`02-Tech/AI/LLM-Basics/`): bewusst noch nicht übernommen, im Migrationsprotokoll offen. Die Altnotiz beruht auf KI-Zusammenfassungen; eine Quelle erst nach Prüfung am Buch anlegen. `draft: true` reicht zum Zurückhalten nicht, weil das Repository öffentlich ist.
- PythonAugmentedDevelopment vor dem Veröffentlichen sichten: `00 Projektwissen` mit persönlichen Angaben (Auftraggeber, Hardware), `Demo interaktive Widgets` ist eine unbearbeitete Chat-Antwort. Das Konzept nennt weitere Studien, die nicht am Original geprüft sind (nur METR ist geprüft).
- Office-365: README listet fehlende Übungs-, Lösungs- und Präsentationsdateien und Angaben zum neuen Outlook, die an einer laufenden Installation zu prüfen sind (Serien-Schaltfläche, Einstellungspfade, Serien-E-Mail über neues Outlook). Materialien zu Zellbezügen und Pivot behalten ihre eigenen Beispiele (TechVision, Online-Shop) – ins Szenario übertragen?
- p5-Kurs: Lizenz für das Repo festlegen, bevor es öffentlich wird. Inhalte vor dem Veröffentlichen gegenlesen (von Claude geschrieben, technisch geprüft, didaktisch noch nicht).
- Programming-Basics: Die Teams-Aufgabe (99a) verweist auf eine Word-Datei mit den Fragen, die im Archiv fehlt.
- Python-Basics vor dem Veröffentlichen sichten: `00 Kursorganisation` mit Zertifikatsvorlage und Projektideen.
- `Knowledge-Archiv` ist laut GitHub bereits archiviert und öffentlich (abgefragt 2026-11-28), obwohl noch nicht alle Kurse herausgelöst sind. Auf privat stellen oder die Historie bereinigen? Das Archiv ist nicht gezielt auf weitere Geheimnisse geprüft.
- Eigene Domain für GitHub Pages? Dann `baseUrl` in `_meta/quartz/quartz.config.yaml` anpassen.
