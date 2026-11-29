---
id: 202611291629
title: Multi-Stage-Builds lassen Bauwerkzeuge aus dem fertigen Image heraus
type: zettel
tags:
  - container
created: 2026-11-29
herkunft: 02-Tech/Virtualization/podman-docker-cachyos-leitfaden.md
---

Zum Bauen eines Programms braucht man Compiler und Entwicklungspakete, zum Ausführen meist nicht. Ein **Multi-Stage-Build** trennt beides in einer Datei (`Containerfile` oder `Dockerfile`). Jede `FROM`-Zeile beginnt eine neue Stufe. In das fertige Image gelangt nur die **letzte**, und was sie aus früheren braucht, kopiert sie gezielt herüber.

```dockerfile
FROM docker.io/library/rust:alpine AS builder
WORKDIR /src
COPY . .
RUN cargo build --release

FROM docker.io/library/alpine
COPY --from=builder /src/target/release/meine-app /usr/local/bin/
CMD ["meine-app"]
```

Die Rust-Werkzeuge und der Quelltext bleiben in der ersten Stufe zurück. Das fertige Image enthält neben dem kleinen Basis-Image nur das Programm. Es ist dadurch kleiner, und es steckt weniger darin, was gepflegt werden muss oder angreifbar sein kann.

Das Programm muss in der letzten Stufe auch laufen können: Benötigte Bibliotheken gehören dorthin. Zum Untersuchen lässt sich mit `--target builder` auch nur bis zu einer früheren Stufe bauen.

## Verbindungen

- [[Ein Container schreibt in eine eigene Schicht über dem Image]] – Images und ihre Schichten
- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – warum Bau- und Laufstufe zusammenpassen müssen
- [[Statisch gelinkte musl-Binaries sind unabhängig von der glibc-Version]] – Programme, die in der letzten Stufe wenig brauchen

## Quellen

- Docker-Dokumentation: [Multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
