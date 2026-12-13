---
id: 202612132151
title: Ein sauberes Journal beweist nicht, dass der Rechner aus war
type: zettel
tags:
  - linux/systemd
created: 2026-12-13
---

Wer prüfen will, ob ein Rechner richtig heruntergefahren ist, sieht sich das Ende des Journals an. Dort stehen zuletzt diese Zeilen:

```text
systemd-shutdown[1]: Syncing filesystems and block devices.
systemd-shutdown[1]: Sending SIGTERM to remaining processes...
systemd-journald[…]: Journal stopped
```

Das sieht sauber aus, sagt aber nur, dass das **Protokollieren** ordentlich endete. Danach beendet systemd die letzten Prozesse, hängt die Dateisysteme aus und gibt das Ausschalten an Kernel und Firmware ab. Bleibt der Rechner dabei hängen, steht davon nichts im Journal.

## Ein zweiter Zeuge

Beim Notebook ist das der Akku. Der Dienst **upower** schreibt den Ladestand mit. Der Vergleich vor dem Ausschalten und nach dem nächsten Start zeigt, ob der Rechner wirklich aus war:

| Pause | Ladestand | Befund |
|---|---|---|
| 9 Stunden | 77 % → 6 % | lief weiter |
| 22 Stunden | 80 % → 79 % | war aus |

Beide Male endete das Journal gleich.

```bash
awk '$3!="unknown" && $2>0 {
  if (t && $1-t > 3*3600)
    printf "%s %s%% -> %s %s%%\n", strftime("%F %H:%M",t), p, strftime("%F %H:%M",$1), $2
  t=$1; p=$2 }' /var/lib/upower/history-charge-<akku>.dat
```

Die Bedingung am Anfang überspringt den Eintrag „0 unknown“, den upower direkt beim Start schreibt. Ohne sie sieht jede Pause wie ein leerer Akku aus. War das Ladegerät angeschlossen, sagt der Vergleich nichts.

## Der allgemeine Gedanke

Ein Protokoll belegt nur, was geschah, solange es geschrieben wurde. Für die Zeit danach braucht man eine Quelle, die unabhängig davon ist.

Getestet auf Fedora Sway Atomic 44. Warum der Rechner hängen blieb, ist noch nicht geklärt.

## Verbindungen

- [[Den Akkustand liest man direkt aus sysfs]] – der aktuelle Wert, hier geht es um den Verlauf
- [[logind bestimmt, was beim Zuklappen eines Notebooks passiert]] – ein anderer Grund, warum ein Notebook weiterläuft

## Quellen

- Eigene Auswertung, 2026-12-13
