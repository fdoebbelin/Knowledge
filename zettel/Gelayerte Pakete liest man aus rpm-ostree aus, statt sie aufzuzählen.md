---
id: 202611262022
title: Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen
type: zettel
tags:
  - linux/atomic
created: 2026-11-26
herkunft: 04-Languages/Rust/Tauri/Von der leeren Toolbx zur installierten Flatpak-App.md
---

Auf Fedora Atomic legt `rpm-ostree install` Pakete über das Basisimage (Layering). Um sie wieder loszuwerden, liegt es nahe, dieselbe Liste an `rpm-ostree uninstall` zu geben. Das scheitert, sobald ein Name darin gar nicht gelayert ist, etwa weil das Paket schon zum Basisimage gehört – dann bricht der ganze Aufruf ab.

Zuverlässiger ist, die Liste aus dem System zu lesen:

```nu
let gelayert = (rpm-ostree status --json | from json | get deployments.0.requested-packages?)
if ($gelayert | is-not-empty) { rpm-ostree uninstall ...$gelayert }
```

Pakete des Basisimages sind kein Layering. Sie zu entfernen wäre Sache von `rpm-ostree override remove`, und das tut man ohne Not nicht. Nach dem Entfernen ist ein Neustart fällig, weil `/usr` als Ganzes getauscht wird.

Vollständiger zeigt `rpm-ostree status -v` den Zustand, mit lokalen, ersetzten und entfernten Paketen. Steht dort `Unlocked`, ist ein `usroverlay` aktiv: Dessen Änderungen tauchen in keiner Liste auf und verschwinden beim nächsten Neustart. Abweichungen in `/etc` findet `ostree admin config-diff`.

## Alles auf einmal zurücksetzen

`rpm-ostree reset` entfernt alle lokalen Änderungen in einem Schritt: gelayerte Pakete, Overrides und ein lokal erzeugtes initramfs. Einzeln geht es mit `--overlays`, `--overrides` und `--initramfs`. Kernelargumente gehören nicht dazu, sie stellt man mit `rpm-ostree kargs` zurück. Eigene Änderungen unter `/etc` und Daten unter `/var` bleiben ebenfalls stehen.

Wer daraus ein eigenes Image bauen will, sichert deshalb **vorher** das Inventar, denn nach dem Zurücksetzen ist die Liste weg:

```nu
rpm-ostree status --json | save rpm-ostree-inventar.json
rpm-ostree kargs | save kargs.txt
ostree admin config-diff | save etc-abweichungen.txt
```

Die Optionen von `reset` sind am Quelltext von rpm-ostree geprüft (2026-12-27), nicht ausprobiert.

## Verbindungen

- [[Auf Fedora Atomic ist das Verzeichnis home ein Symlink]] – derselbe Grund: `/usr` gehört zum unveränderlichen Image
- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – Build-Abhängigkeiten gehören in den Container statt ins Basisimage
- [[Entwickeln auf Fedora Atomic]] – Strukturzettel zu diesem Thema
- [[Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc]] – warum man auf einem bootc-System gar nicht erst layert

## Quellen

- [[Von der leeren Toolbx zur installierten Flatpak-App]]
- rpm-ostree-Quelltext: [`rpmostree-builtin-reset.cxx`](https://github.com/coreos/rpm-ostree/blob/main/src/app/rpmostree-builtin-reset.cxx)
