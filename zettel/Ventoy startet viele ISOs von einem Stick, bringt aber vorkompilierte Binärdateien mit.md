---
id: 202611291738
title: Ventoy startet viele ISOs von einem Stick, bringt aber vorkompilierte Binärdateien mit
type: zettel
tags:
  - linux/boot
  - sicherheit
created: 2026-11-29
herkunft:
  - 02-Tech/Linux/Fedora/00 Ventoy Multiboot-Stick einrichten.md
  - 02-Tech/Linux/Fedora/00b-bootmedien-mediawriter-ventoy.md
---

**Ventoy** richtet einen Stick einmal ein. Danach kopiert man ISO-Dateien einfach darauf, und beim Start wählt man aus einem Menü. Die Datenpartition ist mit exFAT formatiert, auch Dateien über 4 GB passen. Der **Fedora Media Writer** schreibt dagegen genau ein Abbild auf den Stick. Er ist der einfachere Weg, wenn man nur Fedora installieren will. Es gibt ihn auch als Flatpak (`org.fedoraproject.MediaWriter`).

## Einrichten

Aus dem entpackten Ventoy-Paket. **Das gewählte Gerät wird gelöscht**, deshalb vorher mit `lsblk -o NAME,SIZE,MODEL,TRAN` den Stick sicher bestimmen.

```bash
sudo sh Ventoy2Disk.sh -i /dev/sdX    # einrichten
sudo sh Ventoy2Disk.sh -l /dev/sdX    # installierten Stand anzeigen
sudo sh Ventoy2Disk.sh -u /dev/sdX    # Ventoy aktualisieren
```

## Secure Boot

Hier ist die Dokumentation uneinheitlich: Die Seite zur Kommandozeile nennt `-s` zum Einschalten und die Voreinstellung „disabled“. Die Seite zu Secure Boot sagt, seit Version 1.0.76 werde es standardmäßig unterstützt. Man gibt die gewünschte Option an und kontrolliert mit `-l`. Beim ersten Start mit Secure Boot muss ein Schlüssel einmalig in der Firmware aufgenommen werden. Damit vertraut dieser Rechner ihm dauerhaft.

## Der Haken

Das Ventoy-Repository enthält zahlreiche **vorkompilierte Binärdateien**. Die Liste `BLOB_List.md` nennt zu jeder die Herkunft, etwa ein Bauskript oder das Abbild einer anderen Distribution, teils mit dem Hinweis, die Prüfsumme zu vergleichen. Wer dem ausgelieferten Paket vertraut, vertraut auch diesen Dateien. Das selbst nachzuprüfen ist aufwendig. Ein Beleg für eine Hintertür ist das nicht, es ist eine Frage der Nachvollziehbarkeit.

Man lädt Ventoy deshalb nur von der offiziellen Stelle und vergleicht die Prüfsumme.

## Verbindungen

- [[Ob UEFI oder Legacy gilt, entscheidet sich beim Einschalten]] – in welchem Modus der Stick startet
- [[Aus einem Live-System rettet man Ergebnisse vor dem Herunterfahren]] – Arbeiten mit einem gestarteten Live-System

## Quellen

- Ventoy: [Start](https://www.ventoy.net/en/doc_start.html)
- Ventoy: [Secure Boot](https://www.ventoy.net/en/doc_secure.html)
- Ventoy: [BLOB_List.md](https://github.com/ventoy/Ventoy/blob/master/BLOB_List.md)
