---
id: 202612241616
title: Ein Toolbx-Container benutzt das Netz des Hosts
type: zettel
tags:
  - linux/toolbx
  - container
created: 2026-12-24
---

Ein gewöhnlicher Container hat ein eigenes Netz. Damit man einen Dienst darin erreicht, veröffentlicht man einen Port. Bei Toolbx entfällt das: Der Container läuft im **Netz des Hosts**.

```bash
podman inspect --format '{{.HostConfig.NetworkMode}} [{{.NetworkSettings.IPAddress}}]' <container>
# host []
```

Daraus folgt:

- Der Container hat **keine eigene IP-Adresse**, das Feld ist leer. Es gelten die Adressen des Hosts.
- `localhost` ist auf beiden Seiten dasselbe. Ein Entwicklungsserver im Container ist im Browser des Hosts unter `http://localhost:<port>` erreichbar.
- Ein Port ist nur **einmal** frei. Belegt ihn ein Programm auf dem Host oder in einem zweiten Toolbx-Container, scheitert der Start.
- Ein Dienst, der auf allen Adressen lauscht, ist auch von außen erreichbar, soweit die Firewall des Hosts es zulässt.

Ob zwei Umgebungen dasselbe Netz haben, zeigt ein Vergleich dieser Ausgabe:

```bash
readlink /proc/self/ns/net
```

Nachgesehen an vier Toolbx-Containern mit Toolbx 0.4. Die Gleichheit der Netze ist mit `podman run --network host` getestet, der Unterschied mit einem Container ohne diese Angabe.

## Verbindungen

- [[Toolbx ist keine Sandbox]] – das Netz ist nur eines von vielen geteilten Dingen
- [[Eine Portweiterleitung macht einen Dienst im Container vom Host aus erreichbar]] – der Normalfall ohne Toolbx
- [[Namespaces trennen die Sicht, cgroups begrenzen den Verbrauch]] – der Netzwerk-Namespace, der hier nicht getrennt wird
- [[Tauri und Vite müssen denselben festen Port verwenden]] – ein Entwicklungsserver, der so vom Host aus erreichbar ist

## Quellen

- Toolbx: [Projektseite](https://containertoolbx.org/)
- Eigener Test, 2026-12-24
