---
id: 202611291845
title: Flatpak-Quellen gibt es systemweit oder je Benutzer
type: zettel
tags:
  - linux/flatpak
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/00 Flathub einrichten.md
---

Eine Flatpak-Quelle (**Remote**) wie Flathub richtet man entweder für den ganzen Rechner oder nur für sich selbst ein. Ohne Angabe gilt **systemweit**.

```bash
# systemweit
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
# nur für den eigenen Benutzer
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
```

| | systemweit | je Benutzer |
|---|---|---|
| Ablage | `/var/lib/flatpak` | `~/.local/share/flatpak` |
| Rechte zum Einrichten | erhöhte | keine |
| Laufzeitumgebungen | für alle Konten gemeinsam | je Konto eigene |
| Sicherung | nicht Teil des Home | liegt im Home und wandert mit |

Systemweit spart Platz, wenn mehrere Konten dieselben Programme nutzen, und man bestimmt zentral, was verfügbar ist. Je Benutzer kommt man ohne root aus, und die Programme hängen am eigenen Home.

Auf Fedora kann zusätzlich eine Quelle von Fedora selbst eingerichtet sein. Dann gibt es manche Programme doppelt, und bei der Installation wird nachgefragt. `flatpak remotes` zeigt die Quellen, `sudo flatpak remote-modify --disable fedora` schaltet diese ab.

## Wenn die Quelle auf der falschen Seite steht

Ist Flathub nur systemweit eingerichtet, scheitert eine Installation mit `--user`:

```text
$ flatpak install --user flathub <programm>
error: No remote refs found for ‘flathub’
```

Die Meldung klingt, als sei die Quelle leer. Gemeint ist: In der Installation des Benutzers gibt es keine Quelle dieses Namens. Abhilfe ist `remote-add --user` von oben oder die Installation ohne `--user`.

- `sudo` und `--user` passen nicht zusammen. Der Befehl arbeitet dann mit der persönlichen Installation von root.
- Dasselbe Programm kann auf beiden Seiten installiert sein, mit verschiedenen Ständen. `flatpak list --app --columns=application,installation` zeigt es.
- Für systemweite Installationen fragt Flatpak nach Rechten. Unter einem schlanken Fenstermanager wie Sway muss dafür ein **Polkit-Agent** laufen, der das Passwortfenster zeigt.

Für den Alltag genügt systemweit. Je Benutzer lohnt sich etwa für Bauabhängigkeiten oder Testversionen. Die Meldung ist nachgestellt (2026-12-24), der Hinweis zum Polkit-Agenten nicht.

## Verbindungen

- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – Flatpak als Ort für grafische Programme
- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – die Laufzeitumgebungen von Flatpak
- [[Ein lokales Flatpak-Repo trennt das Bauen vom Installieren]] – eine eigene Quelle aus einem Ordner auf dem Rechner

## Quellen

- Flatpak-Dokumentation: [Command Reference](https://docs.flatpak.org/en/latest/flatpak-command-reference.html)
- Flatpak: [Fehlerbericht 6339 zur Meldung](https://github.com/flatpak/flatpak/issues/6339)
- Eigener Test, 2026-12-24
