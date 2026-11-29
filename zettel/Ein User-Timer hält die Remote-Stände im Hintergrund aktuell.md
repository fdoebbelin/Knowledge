---
id: 202611291853
title: Ein User-Timer hält die Remote-Stände im Hintergrund aktuell
type: zettel
tags:
  - git
  - linux/systemd
created: 2026-11-29
herkunft: 02-Tech/Linux/Fedora/systemd-User-Timer für git fetch.md
---

Ein **systemd-Timer** des eigenen Benutzers kann regelmäßig `git fetch` ausführen. Dann stimmt die Anzeige „vor/zurück“ in `git status` oder im Prompt, ohne dass dort jemand auf das Netz warten muss. Als Vorlage geschrieben, bekommt jedes Repository seine eigene Instanz.

`~/.config/systemd/user/git-fetch@.service`

```ini
[Unit]
Description=git fetch für %f
ConditionPathExists=%f/.git

[Service]
Type=oneshot
WorkingDirectory=%f
ExecStart=/usr/bin/git fetch --prune --quiet
Environment=GIT_TERMINAL_PROMPT=0
Environment="GIT_SSH_COMMAND=ssh -o BatchMode=yes"
TimeoutStartSec=60
```

Die zwei `Environment`-Zeilen verhindern, dass Git oder SSH auf eine Eingabe warten, die niemand machen kann. Wer sich über einen SSH-Agenten anmeldet, muss dem Dienst zusätzlich dessen Socket über `SSH_AUTH_SOCK` nennen.

`~/.config/systemd/user/git-fetch@.timer`

```ini
[Unit]
Description=git fetch alle 15 Minuten für %f

[Timer]
OnCalendar=*:0/15
RandomizedDelaySec=2m
Persistent=true

[Install]
WantedBy=timers.target
```

`%f` macht aus dem Instanznamen wieder den absoluten Pfad. `RandomizedDelaySec` verteilt viele Instanzen zeitlich. `Persistent` holt einen verpassten Lauf nach und wirkt nur zusammen mit `OnCalendar`.

## Einschalten und prüfen

Im Repository:

```bash
inst=$(systemd-escape --path "$(git rev-parse --show-toplevel)")
systemctl --user daemon-reload
systemctl --user enable --now "git-fetch@$inst.timer"
systemctl --user list-timers
systemctl --user start "git-fetch@$inst.service"      # einmal sofort
journalctl --user -u "git-fetch@$inst.service" -n 20  # Fehlermeldungen
```

Meldet der Status, die Bedingung sei nicht erfüllt, zeigt der Pfad aus dem Instanznamen nicht auf das Repository.

## Verbindungen

- [[git status fragt das Remote nicht]] – das Problem, das der Timer löst
- [[Eine systemd-Vorlage dient vielen Instanzen]] – wie Pfad und Instanz zusammenhängen
- [[Mit Linger laufen Benutzerdienste auch ohne Anmeldung]] – wenn der Timer auch ohne Sitzung laufen soll

## Quellen

- systemd-Handbuch: [systemd.timer](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
- Git-Dokumentation: [Umgebungsvariablen](https://git-scm.com/docs/git)
