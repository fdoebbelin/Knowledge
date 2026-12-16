---
id: 202612161120
title: Windows nach gescheiterter Linux-Installation zurückholen
type: struktur
tags:
  - windows
  - linux/boot
created: 2026-12-16
---

Ein Rettungsweg für den Fall, dass Windows nach einem Linux-Installationsversuch nicht mehr startet, im schlimmsten Fall mit gelöschter Partitionstabelle. Die Reihenfolge ist zugleich die Reihenfolge im Einsatz: erst sichern und nichts schreiben, dann von der Partitionstabelle Glied für Glied nach oben bis zum Windows-Start. Durchgespielt wurde er im November 2026 an einer Windows-11-SSD, die danach wieder startete.

## Erst sichern, dann ansehen

- [[ddrescue rettet zuerst das Lesbare und merkt sich den Stand]] – ein Abbild der Platte, bevor irgendetwas geschrieben wird
- [[Jeder Windows-Startfehler gehört zu einem Glied der Bootkette]] – aus der Fehlermeldung ablesen, wo man suchen muss
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – klären, ob die Platte oder der PC schuld ist

## Wenn es am PC liegt

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – die häufigste Ursache für „kein bootfähiges Medium“
- [[Die CSM-Einstellung entscheidet, ob die Firmware auf Platten nach UEFI-Startdateien sucht]] – die passende Einstellung im Setup
- [[Setup und Bootmenü erreicht man je Hersteller mit einer anderen Taste]] – wie man überhaupt hineinkommt

## Die Partitionstabelle wiederherstellen

- [[Eine gültige, aber leere GPT wurde neu angelegt und nicht beschädigt]] – welcher Schaden vorliegt
- [[Ob eine gelöschte SSD noch Daten hat, zeigen ihre ersten Sektoren]] – ob sich die Mühe lohnt
- [[Partitionsgrenzen lassen sich aus den Bootsektoren von FAT32 und NTFS zurückrechnen]] – die genaue Lage ermitteln und gegenprüfen
- [[sfdisk schreibt eine GPT sektorgenau aus einem Textskript]] – die Tabelle zurückschreiben, mit Sicherung des alten Stands

## Den Windows-Start reparieren

- [[Eine neu geschriebene GPT bekommt neue Partitions-GUIDs, und Windows bricht mit 0xc0000225 ab]] – warum Windows danach noch nicht startet
- [[Ein Windows-Stick lässt sich unter Linux ohne install.wim bauen]] – das Werkzeug für die Reparatur
- [[bcdboot baut den Windows-Start aus WinPE neu auf]] – die Reparatur selbst, mit Nacharbeiten in Windows

## Booteinträge, wenn sie doch fehlen

- [[UEFI-Booteinträge liegen im Mainboard, nicht auf der Platte]] – warum eine umgezogene Platte keinen Eintrag mitbringt
- [[Viele Consumer-Boards legen Booteinträge selbst an und können keine eigenen anlegen]] – was die Firmware selbst erledigt
- [[Mit BootNext testet man einen Booteintrag gefahrlos]] – einen Eintrag aus Linux anlegen
- [[Mit der UEFI-Shell und bcfg legt man Booteinträge ohne Betriebssystem an]] – einen Eintrag ohne Betriebssystem anlegen

## Arbeitsblätter und Skripte

- [[Booteintraege-BIOS-UEFI-Setup.pdf]] – zwei Seiten: Bootkette, ASUS-Setup, Fehlerbilder, Windows-Stick und `bcdboot`
- [[gpt-rekonstruktion.sh]] – errechnet aus den Bootsektoren ein `sfdisk`-Skript für die Standard-Aufteilung von Windows; liest nur
- [[winpe-vm.nu]] – startet WinPE in einer VM und reicht die Windows-Platte durch, mit Prüfungen vor dem Start

Die Grundlagen zum Start eines PCs stehen unter [[Booten, UEFI und Rettung]], die VM-Werkzeuge unter [[Virtuelle Maschinen mit KVM]].
