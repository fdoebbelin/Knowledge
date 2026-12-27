---
id: 202612271207
title: pixi lohnt sich, sobald ein Projekt native Bibliotheken braucht
type: zettel
tags:
  - python/tooling
created: 2026-12-27
---

uv und pixi richten beide Python-Umgebungen je Projekt ein, mit Lockfile und ohne Aktivieren. Der Unterschied liegt darin, **woher die Pakete kommen**:

| | uv | pixi |
|---|---|---|
| Hauptquelle | PyPI | conda-Kanäle, meist conda-forge |
| Paketformat | Quellen und Wheels | nur fertig gebaute Binärpakete |
| Inhalt | Python-Pakete | auch C- und C++-Bibliotheken, CUDA, Compiler, andere Sprachen |

Solange ein Projekt nur reine Python-Pakete braucht, ist uv der schlankere Weg. Schwierig wird es bei Paketen, die auf Systembibliotheken aufsetzen, etwa GDAL, OpenCV mit eigenen Abhängigkeiten oder CUDA-Stacks. Von PyPI fehlen dann Bibliotheken, die man über das System nachinstallieren oder selbst übersetzen muss. Das conda-Paket bringt sie mit. Die Dokumentation von pixi nennt GDAL als Beispiel: Das PyPI-Paket hat seine binären C-Abhängigkeiten nicht dabei, das conda-Paket schon.

## Faustregel

Kommen im Projekt CUDA, GDAL, FFmpeg oder eine zweite Sprache wie R vor, lohnt sich pixi. Sonst bleibt uv.

## Kein Entweder-oder

- pixi löst PyPI-Pakete mit der Bibliothek von uv auf. `pixi add --pypi <paket>` nimmt ein Paket von PyPI auf, wenn es auf conda-forge fehlt.
- pixi kann eine vorhandene `pyproject.toml` als Manifest benutzen. Es ergänzt dort einen Abschnitt `[tool.pixi.workspace]`, die PyPI-Abhängigkeiten bleiben stehen.

Laut ihrer eigenen Dokumentation sollte man bei pixi Pakete möglichst von conda-forge nehmen und PyPI nur für das, was dort fehlt.

An der Dokumentation von pixi geprüft (2026-12-27), nicht ausprobiert. Die Dokumentation ist die des Herstellers und wirbt für pixi. Wann uv die bessere Wahl ist, sagt sie nicht.

## Verbindungen

- [[uv run braucht keine aktivierte Umgebung]] – der Weg für reine Python-Projekte
- [[Mit pixi run nu öffnet sich Nushell in der Pixi-Umgebung]] – mit einer pixi-Umgebung arbeiten
- [[Rust-Toolchains lassen sich je Container trennen]] – derselbe Gedanke außerhalb von Python: Werkzeuge mit allen Abhängigkeiten je Projekt

## Quellen

- Dokumentation von pixi: [Conda & PyPI](https://pixi.prefix.dev/latest/concepts/conda_pypi/), [Python-Tutorial](https://pixi.prefix.dev/latest/python/tutorial/), [Switching from uv](https://pixi.prefix.dev/latest/switching_from/uv/), [pixi add](https://pixi.prefix.dev/latest/reference/cli/pixi/add/)
