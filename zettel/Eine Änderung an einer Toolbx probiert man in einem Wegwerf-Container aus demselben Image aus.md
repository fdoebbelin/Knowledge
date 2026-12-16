---
id: 202612161055
title: Eine Änderung an einer Toolbx probiert man in einem Wegwerf-Container aus demselben Image aus
type: zettel
tags:
  - linux/toolbx
  - container/podman
created: 2026-12-16
---

Was man in einem Toolbx-Container ändert, bleibt dort: ein installiertes Paket, ein Symlink, eine geänderte Datei unter `/etc`. Einen Versuch rückgängig zu machen ist mühsam, und oft weiß man hinterher nicht mehr genau, was sich alles geändert hat.

Toolbx-Container entstehen aus einem gewöhnlichen Image, etwa `registry.fedoraproject.org/fedora-toolbox:44`. Aus demselben Image startet Podman einen Container, der nach dem Versuch wieder verschwindet:

```bash
podman run --rm --security-opt label=disable \
  -v /:/run/host:ro,rslave \
  registry.fedoraproject.org/fedora-toolbox:44 bash -c '
    ln -s /run/host/var/home/linuxbrew /home/linuxbrew
    /home/linuxbrew/.linuxbrew/bin/zoxide --version'
```

| Angabe | Wirkung |
|---|---|
| `--rm` | Der Container wird nach dem Befehl gelöscht. |
| `-v /:/run/host:ro,rslave` | Der Host ist wie in Toolbx unter `/run/host` sichtbar, aber **nur lesbar**. |
| `--security-opt label=disable` | Ohne diese Angabe verhindert SELinux den Zugriff auf die Host-Dateien. |

Gelingt der Versuch, wiederholt man ihn im echten Container. Misslingt er, ist nichts passiert.

## Grenzen

Der Wegwerf-Container ist keine genaue Kopie der Toolbox. Es fehlen das eingebundene Home mit der Shell-Konfiguration, der eigene Benutzer und alles, was später in der Toolbox installiert wurde. Er zeigt also, ob ein Weg grundsätzlich funktioniert, aber nicht, was im echten Container sonst noch stört.

Angewendet auf Fedora Sway Atomic 44: Ein Symlink zu Homebrew und ein Fedora-Paket wurden so geprüft, bevor einer der beiden Wege in der echten Toolbox umgesetzt wurde. Der Befehl oben lief am 2026-12-16 und gab `zoxide 0.11.0` aus.

## Verbindungen

- [[Homebrew-Programme laufen in einer Toolbx über einen Symlink ins Host-Dateisystem]] – der Fall, der so geprüft wurde
- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – warum das Image vom Versuch unberührt bleibt
- [[Toolbx ist keine Sandbox]] – warum der Host im Versuch nur lesbar eingebunden wird

## Quellen

- Eigener Test, 2026-12-14 und 2026-12-16
