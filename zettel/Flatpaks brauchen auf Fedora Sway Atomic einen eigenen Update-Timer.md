---
id: 202612132153
title: Flatpaks brauchen auf Fedora Sway Atomic einen eigenen Update-Timer
type: zettel
tags:
  - linux/flatpak
  - linux/systemd
  - linux/atomic
created: 2026-12-13
---

Auf image-basierten Systemen kommen Betriebssystem und Programme auf getrennten Wegen. Ein Update des Systems aktualisiert die Flatpaks **nicht** mit. Große Desktop-Umgebungen erledigen das über ihren Software-Laden. Unter Fedora Sway Atomic fehlt so etwas, und einen Timer dafür bringt das System nicht mit. Auf einem beobachteten Rechner lagen die Programme deshalb fünf Monate zurück.

Ein eigener systemd-Timer löst das. Der Dienst `/etc/systemd/system/flatpak-auto-update.service`:

```ini
[Unit]
Description=Update system-wide Flatpaks
Wants=network-online.target
After=network-online.target
StartLimitIntervalSec=3h
StartLimitBurst=6

[Service]
Type=oneshot
ExecStartPre=/usr/bin/nm-online -q -t 60
ExecStart=/usr/bin/flatpak update --system --noninteractive --assumeyes
Restart=on-failure
RestartSec=10min
```

Dazu `flatpak-auto-update.timer` im selben Ordner:

```ini
[Unit]
Description=Update system-wide Flatpaks daily

[Timer]
OnCalendar=daily
Persistent=true
RandomizedDelaySec=10min

[Install]
WantedBy=timers.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now flatpak-auto-update.timer
systemctl list-timers flatpak-auto-update.timer
```

Zwei Zeilen sind für Notebooks wichtig:

- `Persistent=true` holt den Lauf nach, wenn der Rechner um Mitternacht aus war.
- `nm-online` prüft, ob eine Verbindung besteht. Fehlt sie, scheitert der Dienst und versucht es nach zehn Minuten erneut, höchstens sechsmal.

Getestet: Der nachgeholte Lauf startete neun Minuten nach dem Einschalten und aktualisierte die Programme. Die Wiederholung ohne Netz ist noch nicht beobachtet.

## Verbindungen

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – der andere Updateweg
- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – der Timer aktualisiert nur die systemweiten Programme
- [[Ein User-Timer hält die Remote-Stände im Hintergrund aktuell]] – ein Timer für den einzelnen Benutzer

## Quellen

- Handbuchseiten `systemd.timer(5)` und `flatpak-update(1)`
- Eigener Test, 2026-12-13
