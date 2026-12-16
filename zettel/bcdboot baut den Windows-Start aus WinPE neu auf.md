---
id: 202612161114
title: bcdboot baut den Windows-Start aus WinPE neu auf
type: zettel
tags:
  - windows
created: 2026-12-16
---

`bcdboot` kopiert die Startdateien aus einem installierten Windows auf die EFI-Partition und legt dort eine **neue BCD** an, die auf die heutigen Partitionen zeigt. Damit lassen sich Fehler wie 0xc0000225 beheben. Ausführen lässt es sich aus der kleinen Windows-Umgebung **WinPE**, die jede Windows-Installations-ISO mitbringt.

## WinPE starten

1. Nur die zu reparierende Windows-Platte im PC lassen, andere Windows-Platten abklemmen. Ein Booteintrag gehört immer zu einer bestimmten EFI-Partition; bei zwei Windows-Platten startet man leicht die falsche.
2. Vom Windows-Stick im **UEFI-Modus** starten: im Bootmenü den Eintrag mit „UEFI:“ wählen.
3. Auf dem ersten Bildschirm (Sprachauswahl) **Shift+F10** drücken. Es öffnet sich eine Eingabeaufforderung. Die „Computerreparaturoptionen“ braucht man nicht.

## BCD neu schreiben

```bat
diskpart
  list vol
  select vol <Nummer der FAT32-Partition mit 100–200 MB>
  assign letter=S
  exit
dir C:\Users
bcdboot C:\Windows /s S: /f UEFI /l de-DE
bcdedit /store S:\EFI\Microsoft\Boot\BCD /enum
wpeutil reboot
```

- `dir C:\Users` muss die eigenen Benutzerordner zeigen. Sonst liegt Windows unter einem anderen Buchstaben, und der gehört in den `bcdboot`-Befehl.
- `/s S:` nennt die EFI-Partition, `/f UEFI` die Art der Startdateien, `/l de-DE` die Sprache des Bootmenüs.
- Erfolgreich ist es, wenn `bcdboot` „Startdateien wurden erfolgreich erstellt“ meldet und `bcdedit` bei `device` und `osdevice` Laufwerksbuchstaben statt `unknown` zeigt.

Laut Microsoft legt `bcdboot` mit `/s` **keinen** Booteintrag in der Firmware an, sondern verlässt sich auf die Firmware. Im Einsatz hat das ASUS-Mainboard den Eintrag „Windows Boot Manager“ danach selbst erzeugt.

## Danach in Windows

In einer Eingabeaufforderung als Administrator die Wiederherstellungsumgebung neu anmelden, sonst zeigt sie noch auf die alte Partition:

```bat
reagentc /disable
reagentc /enable
reagentc /info
```

Erwartet wird „Windows RE-Status: Enabled“. `bcdedit /enum firmware` listet die Booteinträge; einer mit `device unknown` gehört zu einer entfernten Platte. `{bootmgr}` nie löschen.

Durchgeführt am 2026-11-16 an einer Windows-11-SSD; danach startete Windows normal. Die Bedeutung der Optionen ist an der Microsoft-Dokumentation geprüft (Seitenabruf, 2026-12-16).

## Verbindungen

- [[Eine neu geschriebene GPT bekommt neue Partitions-GUIDs, und Windows bricht mit 0xc0000225 ab]] – der Fehler, den das behebt
- [[Ein Windows-Stick lässt sich unter Linux ohne install.wim bauen]] – woher der Stick kommt
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – WinPE in einer VM statt am PC
- [[Jeder Windows-Startfehler gehört zu einem Glied der Bootkette]] – welche Glieder `bcdboot` erneuert

## Quellen

- Microsoft Learn: [BCDBoot-Befehlszeilenoptionen](https://learn.microsoft.com/de-de/windows-hardware/manufacture/desktop/bcdboot-command-line-options-techref-di)
- Eigener Rettungseinsatz an einer Windows-11-SSD, 2026-11-16
