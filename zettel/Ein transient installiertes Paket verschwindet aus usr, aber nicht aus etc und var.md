---
id: 202612271221
title: Ein transient installiertes Paket verschwindet aus usr, aber nicht aus etc und var
type: zettel
tags:
  - linux/atomic
created: 2026-12-27
---

Wer auf einem bootc-System kurz ein Werkzeug wie `strace` braucht, muss es nicht layern. Es gibt zwei transiente Wege:

```bash
sudo dnf install --transient strace     # dnf5 legt das Overlay selbst an
sudo bootc usr-overlay                  # oder: erst /usr beschreibbar machen …
sudo dnf install strace                 # … dann wie gewohnt installieren
```

Beide legen ein beschreibbares Overlay über `/usr`, das beim Neustart verworfen wird. Es liegt in einem `tmpfs`, also im **Arbeitsspeicher**, standardmäßig mit höchstens der Hälfte des RAMs. Große Pakete können es füllen, dann kommt `No space left on device`.

## Was bleibt

Das Overlay gilt nur für `/usr`. Pakete legen aber oft auch Dateien unter `/etc` und `/var` an, und die **überleben den Neustart**. Nach dem Test ist `/usr` wieder sauber, eine Konfigurationsdatei in `/etc` kann aber auf eine Bibliothek zeigen, die es nicht mehr gibt.

- Testpakete vor dem Neustart wieder deinstallieren, dann verschwinden auch ihre Dateien in `/etc`.
- dnf5 bricht eine transiente Installation ab, wenn sie einen geschützten Pfad ändern würde. Die Liste steht in `/etc/dnf/usr-drift-protected-paths.d/*.conf`, je Zeile ein Pfad oder Muster wie `/etc/pam.d/*`.
- Abweichungen in `/etc` gegenüber dem Image zeigt `ostree admin config-diff`.

`bootc usr-overlay` lässt sich ohne Neustart nur mit `umount -l /usr` wieder lösen, weil fast immer ein Prozess das Overlay offen hält.

An den Handbuchseiten von bootc und dnf5 geprüft, nicht ausprobiert.

## Verbindungen

- [[Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc]] – warum man nicht einfach layert
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – dort tauchen transiente Pakete nicht auf
- [[Eine Änderung an einer Toolbx probiert man in einem Wegwerf-Container aus demselben Image aus]] – derselbe Gedanke für Container

## Quellen

- bootc: [bootc-usr-overlay(8)](https://bootc.dev/bootc/man/bootc-usr-overlay.8.html)
- dnf5: [dnf5.conf(5)](https://dnf5.readthedocs.io/en/latest/dnf5.conf.5.html), Einträge `persistence` und `usr_drift_protected_paths`
