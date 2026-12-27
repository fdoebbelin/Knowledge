---
id: 202612271206
title: uv nimmt bei --python auch den Ordner einer Umgebung
type: zettel
tags:
  - python/tooling
created: 2026-12-27
---

Von sich aus findet uv eine virtuelle Umgebung nur, wenn sie aktiviert ist oder `.venv` heißt. Eine Umgebung mit anderem Namen übersieht es:

```text
$ uv venv .jupymd
$ uv pip install six
error: No virtual environment found; run `uv venv` to create an environment, or pass `--system` to install into a non-virtual environment
```

Man muss die Umgebung dafür nicht aktivieren. Es genügt, ihren **Ordner** mit `--python` anzugeben:

```nu
uv pip install six --python .jupymd
uv run --python .jupymd python -c "import sys; print(sys.executable)"
```

Der zweite Befehl gibt den Interpreter in `.jupymd` aus. Die Umgebungsvariable `VIRTUAL_ENV=.jupymd` wirkt für `uv pip` genauso.

## Kein Unterschied zwischen den Systemen

Den Interpreter selbst anzugeben ist umständlicher. Er liegt unter Windows in `.jupymd\Scripts\python.exe`, sonst in `.jupymd/bin/python`. Anleitungen bauen deshalb gern eine Weiche nach dem Betriebssystem, in Nushell etwa mit `$nu.os-info.name`. Mit dem Ordner ist sie überflüssig, der Befehl lautet auf jedem System gleich.

Getestet mit uv 0.10.4 unter Windows, aufgerufen aus bash und Nushell 0.116.1 (2026-12-27). Unter Linux ist es nicht ausprobiert. Die Kurzhilfe von uv nennt für `--python` nur „den Interpreter“, den Ordner erwähnt sie nicht.

## Verbindungen

- [[uv run braucht keine aktivierte Umgebung]] – der Normalfall mit `.venv` im Projekt, für den man gar nichts angeben muss
- [[Nushell aktiviert eine virtuelle Umgebung mit overlay use]] – der Weg mit Aktivierung, wenn man sie doch will

## Quellen

- Eigener Test, 2026-12-27
- Hilfe von uv: `uv pip install --help`, `uv run --help`
