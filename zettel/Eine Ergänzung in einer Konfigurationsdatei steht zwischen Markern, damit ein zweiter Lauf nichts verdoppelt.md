---
id: 202612271242
title: Eine Ergänzung in einer Konfigurationsdatei steht zwischen Markern, damit ein zweiter Lauf nichts verdoppelt
type: zettel
tags:
  - nushell
created: 2026-12-27
---

Ein Einrichtungsskript, das mit `save --append` eine Zeile an `env.nu` oder `.bashrc` hängt, darf nur einmal laufen. Beim zweiten Lauf steht die Zeile doppelt da, nach einer Korrektur stehen alte und neue Fassung untereinander.

Wiederholbar wird es, wenn jede Ergänzung zwischen zwei **Markerzeilen** mit einem festen Namen steht:

```text
# >>> editor >>>
$env.EDITOR = 'hx'
# <<< editor <<<
```

Das Skript sucht dann nach den Markern: Gibt es sie, ersetzt es nur, was dazwischen steht. Gibt es sie nicht, hängt es den ganzen Block an. Was sonst in der Datei steht, bleibt unberührt.

```nu
def ensure-block [datei: path, marke: string, inhalt: string] {
    let anfang = $"# >>> ($marke) >>>"
    let ende = $"# <<< ($marke) <<<"
    let block = $"($anfang)\n($inhalt)\n($ende)"
    let alt = if ($datei | path exists) { open --raw $datei } else { "" }
    let zeilen = ($alt | lines)
    let a = ($zeilen | enumerate | where item == $anfang | get index.0?)
    let e = ($zeilen | enumerate | where item == $ende | get index.0?)
    let neu = if $a != null and $e != null {
        ($zeilen | first $a) ++ ($block | lines) ++ ($zeilen | skip ($e + 1)) | str join "\n"
    } else if ($alt | is-empty) { $block } else {
        $"($alt | str trim --right)\n\n($block)"
    }
    $"($neu)\n" | save --force $datei
}

ensure-block $nu.env-path "editor" "$env.EDITOR = 'hx'"
```

Der Name nach `>>>` sagt später auch, welches Skript die Zeilen geschrieben hat. Dasselbe Muster benutzt etwa `conda init` für seine Einträge in den Startdateien der Shell.

Getestet mit Nushell 0.116: Zwei Läufe ergaben einen Block, ein Lauf mit geändertem Inhalt ersetzte ihn, Zeilen danach blieben stehen.

## Verbindungen

- [[Ein Fehler in env.nu lässt alle folgenden Zeilen aus]] – warum man nach jeder Änderung `nu-check` laufen lässt
- [[Eine tmpfiles-Regel verlinkt Konfiguration aus dem Image nach var]] – ein anderer Weg, Konfiguration wiederholbar einzurichten
- [[In Nushell ist PATH eine Liste]] – was typischerweise in einem solchen Block steht

## Quellen

- Eigener Test, 2026-12-27
