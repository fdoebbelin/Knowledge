---
id: 202611291643
title: BitLocker in einer VM hängt an ihrem virtuellen TPM
type: zettel
tags:
  - virtualisierung/kvm
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/KVM-QEMU/11-kvm-windows11-vm.md
---

BitLocker, die Laufwerksverschlüsselung von Windows, arbeitet mit dem **TPM** zusammen: Es prüft damit, ob das System unverändert startet. In einer VM ist das TPM meist emuliert (`swtpm`), und sein Zustand ist eine Reihe von Dateien auf dem Host.

Wer die Platte einer solchen VM in eine **neu angelegte** VM hängt, gibt ihr ein neues, leeres TPM. Die Schlüssel passen dann nicht mehr, und Windows verlangt den **Wiederherstellungsschlüssel** (bei Microsoft das 48-stellige „recovery password“).

## Umziehen

| vorhanden | Folge |
|---|---|
| nur die Platte | NVRAM und TPM entstehen neu; Wiederherstellungsschlüssel nötig |
| Platte, XML, NVRAM und TPM-Zustand | die VM lässt sich mit ihrem alten TPM wiederherstellen |

Bei einem so wiederhergestellten Windows 11 (Fedora Atomic, Juli 2026) blieb BitLocker ohne Nachfrage nutzbar. Verlassen sollte man sich darauf nicht: Auch Änderungen an Firmware, Bootmanager oder Startreihenfolge können die Wiederherstellung auslösen. **Den Schlüssel vor jedem Umzug und jeder Hardware-Änderung bereitlegen.**

## Verbindungen

- [[Zu einer VM-Sicherung gehören Definition, Platte, NVRAM und TPM-Zustand]] – was für die vollständige Wiederherstellung nötig ist
- [[Eine ausgebaute Windows-SSD lässt sich in einer VM prüfen]] – derselbe Wechsel der Plattform mit einem echten Laufwerk

## Quellen

- Microsoft Learn: [BitLocker overview](https://learn.microsoft.com/en-us/windows/security/operating-system-security/data-protection/bitlocker/)
- Microsoft Learn: [BitLocker recovery overview](https://learn.microsoft.com/en-us/windows/security/operating-system-security/data-protection/bitlocker/recovery-overview)
