---
id: 202612241604
title: Ein angepinntes Deployment bleibt bei Updates erhalten
type: zettel
tags:
  - linux/atomic
created: 2026-12-24
---

Ein image-basiertes Fedora räumt alte Systemstände selbst auf. Neben dem neuen Stand bleibt normalerweise nur der vorige als Rückweg. Wer einen bestimmten Stand länger behalten will, etwa die alte Hauptversion nach einem Wechsel, muss ihn **anpinnen**:

```bash
rpm-ostree status              # Reihenfolge ansehen, oben ist Index 0
sudo ostree admin pin booted   # den laufenden Stand behalten
```

Statt `booted` geht auch die Nummer oder `rollback`. In `rpm-ostree status` steht danach `Pinned: yes`. Im Bootmenü bleibt der Stand auswählbar.

Der richtige Zeitpunkt ist **vor** `bootc switch` oder einem großen Update. Beobachtet: Vor einem Wechsel gab es drei Stände, nach dem Neustart nur noch den neuen und den angepinnten. Der dritte war ohne Rückfrage verschwunden.

## Wieder entfernen

`rpm-ostree cleanup` lässt angepinnte Stände laut Handbuch in Ruhe. Man löst den Pin und entfernt den Stand gezielt:

```bash
sudo ostree admin status            # Nummer prüfen, sie verschiebt sich mit jedem Update
sudo ostree admin pin --unpin 2
sudo ostree admin undeploy 2
```

Den gerade laufenden Stand kann `undeploy` nicht entfernen. Ein vergessener Pin hält das alte System dauerhaft auf der Platte.

Angepinnt wird nur das System. `/var` und damit die Benutzerdaten sind für alle Stände dieselben. Hat ein Programm seine Daten auf ein neues Format umgestellt, hilft der alte Stand dort nicht.

## Verbindungen

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – woher die Systemstände kommen
- [[bootc aktualisiert das Betriebssystem als Container-Image]] – `switch` und `rollback`
- [[Auf Fedora Atomic hat jedes Deployment ein eigenes Verzeichnis etc]] – was jeder Stand für sich hat
- [[Die Größen in podman images zählen gemeinsame Schichten mehrfach]] – Platz schaffen an anderer Stelle

## Quellen

- Handbuchseiten `ostree-admin-pin(1)`, `ostree-admin-undeploy(1)` und `rpm-ostree(1)`
- Eigene Beobachtung auf Fedora Sway Atomic beim Wechsel von 44 auf 45, 2026-12-22 und 2026-12-23
