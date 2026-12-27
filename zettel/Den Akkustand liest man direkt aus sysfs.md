---
id: 202611291850
title: Den Akkustand liest man direkt aus sysfs
type: zettel
tags:
  - linux
  - hardware
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/Akkustatus anzeigen.md
---

Der Kernel stellt Angaben zur Stromversorgung als Dateien unter `/sys/class/power_supply/` bereit (**sysfs**). Um den Akku abzufragen, braucht es deshalb kein zusätzliches Programm.

```bash
ls /sys/class/power_supply/              # vorhandene Stromquellen
cat /sys/class/power_supply/BAT0/capacity
cat /sys/class/power_supply/BAT0/status
```

| Datei | Inhalt |
|---|---|
| `capacity` | Ladestand in Prozent, 0 bis 100 |
| `status` | `Charging`, `Discharging`, `Not charging`, `Full` oder `Unknown` |

Wie der Akku heißt, hängt vom Gerät ab, etwa `BAT0` oder `BAT1`. Ein Skript sucht deshalb besser nach dem Muster, statt einen Namen fest einzutragen:

```nu
def akku [] {
    let pfad = (ls /sys/class/power_supply/BAT* | first | get name)
    {
        prozent: (open --raw $"($pfad)/capacity" | str trim | into int)
        status: (open --raw $"($pfad)/status" | str trim)
    }
}
```

## Verbindungen

- [[logind bestimmt, was beim Zuklappen eines Notebooks passiert]] – eine weitere Einstellung rund ums Notebook
- [[Das Rechnermodell steht ohne Root-Rechte in sysfs]] – eine weitere Angabe, für die es kein Zusatzprogramm braucht
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – so entsteht im Beispiel der Pfad

## Quellen

- Linux-Kernel: [ABI, sysfs-class-power](https://www.kernel.org/doc/Documentation/ABI/testing/sysfs-class-power)
