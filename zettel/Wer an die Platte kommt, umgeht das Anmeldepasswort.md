---
id: 202612161130
title: Wer an die Platte kommt, umgeht das Anmeldepasswort
type: zettel
tags:
  - sicherheit
  - linux
created: 2026-12-16
---

Das Anmeldepasswort schützt nur das **laufende** System. Wer den Rechner von einem eigenen Stick starten oder die Platte ausbauen kann, liest die Dateien direkt und braucht das Passwort nicht. Er kann es sogar ändern, denn die Passwortdatei ist auf der Platte eine gewöhnliche Datei.

Genau darauf beruht der Rettungsweg für ein vergessenes Passwort. Was dem Besitzer hilft, hilft ebenso jedem, der den Rechner kurz in der Hand hat.

## Was dagegen schützt

- **Verschlüsselung der Platte** (unter Linux LUKS): Ohne deren Passphrase sind die Daten auch vom Live-Stick aus nicht lesbar. Dann ist allerdings auch kein Passwort-Reset von außen mehr möglich – wer die Passphrase vergisst, verliert die Daten.
- **Ein Passwort für Firmware-Setup und Bootmenü** erschwert das Starten fremder Sticks, hilft aber nicht, wenn die Platte ausgebaut wird.
- **Secure Boot** verhindert nur nicht signierte Bootloader; ein offizieller Live-Stick startet trotzdem.

Für Schulungs- und Übungsrechner ist der offene Zugang oft gewollt. Für ein Notebook, das unterwegs verloren gehen kann, ist er es nicht.

## Verbindungen

- [[Ein vergessenes Fedora-Passwort setzt man aus einem Live-System zurück]] – derselbe Weg, als Rettung genutzt
- [[BitLocker in einer VM hängt an ihrem virtuellen TPM]] – Windows' Gegenstück zur Plattenverschlüsselung
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – auch Windows-Daten sind ohne Verschlüsselung von außen lesbar

## Quellen

- Eigene Überlegung, 2026-12-16
