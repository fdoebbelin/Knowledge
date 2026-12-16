---
id: 202611291739
title: Booten, UEFI und Rettung
type: struktur
tags:
  - linux/boot
created: 2026-11-29
---

Wie ein PC startet, was man tut, wenn er es nicht tut, und wie man dabei keine Daten verliert. Zuerst die Grundlagen zu UEFI, dann die Arbeit mit Booteinträgen, zuletzt Prüfen und Retten aus einem Live-System.

## Wie der Start funktioniert

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – das Zusammenspiel von NVRAM und EFI-Systempartition
- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – den Modus erkennen
- [[Der Fallback-Pfad startet eine Platte auch ohne Booteintrag]] – der Start ohne Eintrag

## Ändern und umbauen

- [[Mit BootNext testet man einen Booteintrag gefahrlos]] – `efibootmgr` mit Rückweg
- [[Fedora Atomic lässt sich ohne Neuinstallation auf UEFI umstellen]] – Entwurf, nicht auf echter Hardware erprobt

## Im Setup der Firmware

- [[Setup und Bootmenü erreicht man je Hersteller mit einer anderen Taste]] – der Weg hinein, auch ohne Tastenrennen
- [[Die CSM-Einstellung entscheidet, ob die Firmware auf Platten nach UEFI-Startdateien sucht]] – Legacy, gemischt oder nur UEFI
- [[Viele Consumer-Boards legen Booteinträge selbst an und können keine eigenen anlegen]] – was tun, wenn das Setup nichts anlegen kann
- [[Mit der UEFI-Shell und bcfg legt man Booteinträge ohne Betriebssystem an]] – Einträge ohne Betriebssystem

## Live-System

- [[Ventoy startet viele ISOs von einem Stick, bringt aber vorkompilierte Binärdateien mit]] – Bootmedien erstellen
- [[Aus einem Live-System rettet man Ergebnisse vor dem Herunterfahren]] – nichts beim Ausschalten verlieren

## Prüfen und retten

- [[Ein beschädigtes btrfs prüft man zuerst nur lesend]] – das Dateisystem untersuchen
- [[SMART-Werte helfen zu entscheiden, ob man eine SSD tauscht]] – den Datenträger beurteilen
- [[ddrescue rettet zuerst das Lesbare und merkt sich den Stand]] – Daten von defekten Datenträgern holen
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – Platte oder PC als Ursache trennen

## Zugang verloren

- [[Ein vergessenes Fedora-Passwort setzt man aus einem Live-System zurück]] – das Passwort von außen neu setzen (Entwurf)
- [[Auf Fedora Atomic hat jedes Deployment ein eigenes Verzeichnis etc]] – welche Passwortdatei dabei zählt
- [[Wer an die Platte kommt, umgeht das Anmeldepasswort]] – warum das überhaupt geht und was dagegen schützt

Den ganzen Weg, ein verschwundenes Windows zurückzuholen – bis zur wiederhergestellten Partitionstabelle –, beschreibt [[Windows nach gescheiterter Linux-Installation zurückholen]].
