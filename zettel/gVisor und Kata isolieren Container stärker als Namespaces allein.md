---
id: 202611291607
title: gVisor und Kata isolieren Container stärker als Namespaces allein
type: zettel
tags:
  - container
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Virtualization/00 Virtualisierung und Container ein technischer Marktüberblick.md
---

Bei gewöhnlichen Containern sprechen die Prozesse direkt mit dem Kernel des Hosts. Wo das zu wenig Trennung ist, etwa bei fremdem Code, schieben zwei Ansätze eine weitere Grenze dazwischen. Beide lassen sich weiter mit Container-Werkzeugen benutzen.

**gVisor** ist ein Anwendungskernel, der selbst als normales Programm im Userspace läuft. Er ist in Go geschrieben und stellt eine Linux-ähnliche Schnittstelle bereit. Er fängt die Systemaufrufe der Anwendung ab und behandelt sie selbst. Die Anwendung hat es so zuerst mit gVisor zu tun statt mit dem Kernel des Hosts.

**Kata Containers** startet Container in leichtgewichtigen virtuellen Maschinen. Dort läuft ein eigener Kernel. Die Grenze ist damit die einer VM.

| | gewöhnlicher Container | gVisor | Kata |
|---|---|---|---|
| Wer beantwortet Systemaufrufe? | Kernel des Hosts | gVisor | Kernel in der VM |

## Verbindungen

- [[Container teilen sich den Kernel des Hosts, VMs bringen einen eigenen mit]] – die Schwäche, an der beide ansetzen
- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – die Trennung ohne diese Zusatzschicht
- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – bei Code von Agenten zählt, wie fest die Grenze ist

## Quellen

- gVisor: [Dokumentation](https://gvisor.dev/docs/)
- [Kata Containers](https://katacontainers.io/)
