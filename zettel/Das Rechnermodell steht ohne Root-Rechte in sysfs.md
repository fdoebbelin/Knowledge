---
id: 202612270752
title: Das Rechnermodell steht ohne Root-Rechte in sysfs
type: zettel
tags:
  - linux
created: 2026-12-27
---

Um Treiber, Handbuch oder BIOS-Update zu finden, braucht man die genaue Modellbezeichnung. Oft wird dafür `sudo dmidecode -t system` genannt. Der Kernel stellt dieselben Angaben der Firmware aber als Dateien bereit, die jeder lesen darf:

```bash
cat /sys/class/dmi/id/sys_vendor
cat /sys/class/dmi/id/product_name
cat /sys/class/dmi/id/product_version
```

Hersteller füllen die Felder verschieden. Bei einem Lenovo stand in `product_name` nur das Kürzel `80Y7` und der lesbare Name in `product_version`. Man sieht sich also beide an. `hostnamectl` zeigt das Modell ebenfalls.

**Was geschützt bleibt:** Seriennummern (`product_serial`, `board_serial`, `chassis_serial`) und `product_uuid` darf nur root lesen, weil sie das einzelne Gerät eindeutig kennzeichnen. Wer eine Ausgabe von `dmidecode` in ein Forum oder einen Chat stellt, entfernt diese Zeilen vorher.

Die Dateirechte sind auf Fedora 45 nachgesehen.

## Verbindungen

- [[Den Akkustand liest man direkt aus sysfs]] – dieselbe Quelle für eine andere Angabe
- [[Monitornamen in Sway und kanshi enthalten die Seriennummer]] – noch eine Stelle, an der Seriennummern unbemerkt mitkommen

## Quellen

- Handbuchseiten `dmidecode(8)` und `hostnamectl(1)`
- Eigene Prüfung, 2026-12-27
