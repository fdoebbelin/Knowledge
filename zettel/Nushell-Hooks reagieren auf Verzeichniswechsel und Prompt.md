---
id: 202612221429
title: Nushell-Hooks reagieren auf Verzeichniswechsel und Prompt
type: zettel
tags:
  - shell/nushell
created: 2026-12-22
---

Ein **Hook** ist Code, den Nushell bei einem bestimmten Ereignis von selbst ausführt. Die ersten beiden reichen, um etwas über das aktuelle Verzeichnis auf dem Laufenden zu halten:

| Hook | läuft | geeignet für |
|---|---|---|
| `env_change.PWD` | wenn sich das Verzeichnis geändert hat | Meldungen beim Betreten und Verlassen |
| `pre_prompt` | vor jedem Prompt | nur sehr Schnelles |
| `pre_execution` | nach Enter, bevor der Befehl startet | Hinweise zu einem bestimmten Befehl |

```nu
$env.config.hooks.env_change = ($env.config.hooks.env_change? | default {} | upsert PWD {|r|
    $r.PWD? | default [] | append {|vorher, nachher| print $"($vorher) → ($nachher)" }
})
```

Mit `append` bleiben vorhandene Hooks erhalten, etwa die von zoxide.

In `pre_execution` liefert `commandline` die eingegebene Zeile. So erinnert ein Hook zum Beispiel daran, mit welchem Cluster `kubectl` gleich spricht:

```nu
$env.config.hooks.pre_execution = ($env.config.hooks.pre_execution | append {||
    if (commandline | str starts-with "kubectl") {
        print $"Kontext: (^kubectl config current-context)"
    }
})
```

Eine Sperre ist das nicht: Im Test lief der Befehl auch dann weiter, wenn der Hook mit einem Fehler abbrach.

## Was man wissen muss

- **Langsames gehört nicht in `pre_prompt`.** Der Prompt erscheint erst, wenn der Hook fertig ist. Ein `git fetch` startet man dort im Hintergrund und nicht bei jedem Aufruf. Beim Wechsel in ein Repository fällt eine kurze Wartezeit weniger auf.
- **Beim Start läuft der Hook einmal mit.** `$vorher` ist dann `null`.
- **Verglichen wird von Prompt zu Prompt.** `cd ../.. ; cd projekt` in einer Zeile löst einen einzigen Aufruf aus.
- **Auch Unterordner zählen.** Wer nur auf einen Projektwechsel reagieren will, vergleicht die Wurzel des Repositorys.
- **Nur interaktiv.** In Skripten und bei `nu -c` laufen `env_change` und `pre_prompt` nicht.

Ein systemd-Timer kann dagegen auch arbeiten, wenn keine Shell offen ist. In das Terminal schreiben kann er nicht ohne Weiteres.

Getestet mit Nushell 0.115.1, `pre_execution` mit `echo` statt `kubectl`.

## Verbindungen

- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – der andere Weg zu einem aktuellen Stand
- [[git status fragt das Remote nicht]] – warum man überhaupt automatisch holen möchte
- [[zoxide ordnet Verzeichnisse nach Häufigkeit und Aktualität]] – ein Werkzeug, das sich über einen solchen Hook einklinkt
- [[Ein Fehler in env.nu lässt alle folgenden Zeilen aus]] – warum ein Hook am besten hinter den wichtigen Zeilen steht

## Quellen

- Nushell Book: [Hooks](https://www.nushell.sh/book/hooks.html)
- Eigener Test, 2026-12-22 und 2026-12-24
