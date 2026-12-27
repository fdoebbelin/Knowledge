---
id: 202612271219
title: bootc status zeigt, ob ein System schon einem Container-Image folgt
type: zettel
tags:
  - linux/atomic
created: 2026-12-27
---

Auf einem Fedora Atomic, das aus der ISO installiert ist, funktioniert `bootc status`. Es listet zwei Einträge, `booted` und `rollback`. Das sind keine zwei Images, sondern die beiden Deployments, die jedes image-basierte Fedora vorhält: das laufende und das vorige.

Ob das System tatsächlich einem **Container-Image** folgt, zeigt erst das Feld `image` in der Vorgabe:

```bash
bootc status --format=json | jq .spec.image
```

In Nushell: `bootc status --format=json | from json | get spec.image`.

- **`null`:** Das System folgt keinem Image. Es stammt aus einem klassischen OSTree-Stand und wird weiter mit `rpm-ostree upgrade` aktualisiert. `bootc` kann die Deployments nur lesen, weil beide Werkzeuge denselben Unterbau benutzen.
- **ein Image-Name:** Das System folgt diesem Image, `bootc upgrade` holt dessen neuen Stand.

Den Wechsel macht `bootc switch <image>`. Danach steht beim gestarteten Eintrag ein Image mit Digest. Der alte OSTree-Stand bleibt als `rollback` erhalten, bis ihn ein späteres Update verdrängt.

Einen Schalter „das ist bootc, das ist rpm-ostree“ gibt es laut Handbuch nicht, die Werkzeuge teilen sich denselben Code. Hat ein Deployment das Merkmal `incompatible`, sind Pakete gelayert. Dann ist rpm-ostree für Änderungen zuständig.

An der Dokumentation von bootc geprüft, nicht ausprobiert. Das Beispiel mit der Silverblue-ISO stammt aus einer Beobachtung.

## Verbindungen

- [[bootc aktualisiert das Betriebssystem als Container-Image]] – was es heißt, einem Image zu folgen
- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – woher die zwei Deployments kommen
- [[Ein angepinntes Deployment bleibt bei Updates erhalten]] – den alten Stand vor `bootc switch` dauerhaft behalten
- [[Ein gelayertes Paket nimmt das System aus dem Update-Weg von bootc]] – was das Merkmal `incompatible` bedeutet

## Quellen

- bootc: [bootc-status(8)](https://bootc.dev/bootc/man/bootc-status.8.html), [Package manager integration](https://bootc.dev/bootc/bootc-package-managers.7.html) (Abschnitt „Detecting image-based systems“)
