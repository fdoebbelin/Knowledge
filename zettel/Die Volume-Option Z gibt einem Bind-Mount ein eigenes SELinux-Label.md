---
id: 202611291622
title: Die Volume-Option Z gibt einem Bind-Mount ein eigenes SELinux-Label
type: zettel
tags:
  - container/podman
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

**SELinux** entscheidet anhand von Labels, worauf ein Prozess zugreifen darf. Ein eingehängtes Host-Verzeichnis trägt meist ein Label, mit dem der Container nicht arbeiten darf. Dann meldet er „Permission denied“, obwohl die Dateirechte stimmen. Ob SELinux Regeln durchsetzt, zeigt `getenforce` (`Enforcing`).

Mit einem Zusatz an der Volume-Angabe beschriftet Podman die Dateien neu:

| Zusatz | Label |
|---|---|
| `:z` | gemeinsam: mehrere Container teilen sich den Inhalt |
| `:Z` | privat: nur für diesen Container |

```bash
podman run --rm -v ./webseite:/inhalt:Z docker.io/library/alpine ls /inhalt
```

## Vorsicht

Der Zusatz **ändert die Labels auf dem Host**, er wirkt also nicht nur im Container.

- **Systemverzeichnisse nie umbeschriften.** Die Podman-Dokumentation warnt, dass dann andere durch SELinux eingeschränkte Dienste ausfallen können.
- **Nicht das ganze Home-Verzeichnis** auf diese Weise einhängen. Für diesen Fall nennt die Dokumentation den Weg, die SELinux-Trennung für den einen Container abzuschalten: `--security-opt label=disable`. Der Container ist dann entsprechend weniger abgeschirmt.

Am sichersten nimmt man `:z` oder `:Z` nur für Verzeichnisse, die eigens für Container angelegt sind. Harmlos ist die Option also nicht, auch wenn sie auf Systemen ohne SELinux nicht auffällt.

## Verbindungen

- [[Bind-Mounts zeigen ein Host-Verzeichnis, benannte Volumes verwaltet Podman]] – die Einhängung, an die der Zusatz gehört
- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – SELinux als weitere Schicht der Trennung
- [[Toolbx ist keine Sandbox]] – ein Container, der bewusst auf Abschirmung verzichtet

## Quellen

- Podman-Handbuch: [podman run, Option --volume](https://docs.podman.io/en/latest/markdown/podman-run.1.html)
