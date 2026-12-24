---
id: 202612241615
title: Eine Prozessgruppe beendet man mit einem einzigen kill
type: zettel
tags:
  - linux
created: 2026-12-24
---

Viele Programme starten weitere Programme. Ein Entwicklungsserver zieht zum Beispiel einen Compiler, einen Webserver und ein Fenster nach sich. Beendet man nur den ersten Prozess, können die übrigen weiterlaufen:

```text
nach kill 64402:
  PID    PPID   PGID   ARGS
  64404  5685   64402  sleep 301
  64405  5685   64402  sleep 302
```

Die Kinder haben jetzt einen anderen Elternprozess, tragen aber noch dieselbe **Prozessgruppe** (PGID). Über sie erreicht man alle auf einmal. Ein Minus vor der Nummer meint die Gruppe:

```bash
kill -TERM -- -64402
```

Das `--` sorgt dafür, dass die negative Nummer nicht als Option gelesen wird.

## Im Hintergrund starten und gezielt beenden

`setsid` startet ein Programm in einer eigenen Sitzung mit eigener Gruppe, gelöst vom Terminal:

```bash
setsid --fork sh -c 'echo $$ > server.pid; exec mein-server' </dev/null >server.log 2>&1
kill -TERM -- -"$(cat server.pid)"
```

- Die Shell ist die erste in der neuen Gruppe. Ihre Nummer ist deshalb zugleich die der Gruppe.
- `exec` ersetzt die Shell durch das Programm, die Nummer bleibt gültig.
- Startet ein Kind selbst eine neue Sitzung, gehört es nicht mehr dazu und bleibt übrig.

Vor dem `kill` prüfen, ob die Nummer noch stimmt (`ps -o pid,pgid,args -p <nummer>`). Nach einem Neustart kann sie einem fremden Prozess gehören.

In Nushell setzt man die negative Nummer als Text zusammen: `^kill -TERM -- $"-($pgid)"`.

Getestet mit harmlosen Testprozessen auf Fedora 45, auch aus Nushell 0.115.1.

## Verbindungen

- [[Tauri und Vite müssen denselben festen Port verwenden]] – woran man übrig gebliebene Prozesse oft bemerkt
- [[Nushell-Befehle verdecken gleichnamige Programme]] – warum in Nushell `^kill` steht
- [[Quadlet macht aus einer Textdatei einen systemd-Dienst für einen Container]] – für Dauerhaftes übernimmt systemd das Starten und Beenden

## Quellen

- Handbuchseiten `kill(1)` und `setsid(1)`
- Eigener Test, 2026-12-24
