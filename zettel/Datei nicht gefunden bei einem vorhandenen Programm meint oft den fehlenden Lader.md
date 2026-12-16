---
id: 202612161056
title: Datei nicht gefunden bei einem vorhandenen Programm meint oft den fehlenden Lader
type: zettel
tags:
  - linux
created: 2026-12-16
---

Manchmal scheitert der Aufruf eines Programms, obwohl die Datei nachweislich da und ausführbar ist:

```text
bash: /pfad/zum/programm: cannot execute: required file not found
```

Die Meldung nennt das Programm, gemeint ist aber eine andere Datei: der **Lader** (dynamic loader, im ELF-Kopf „interpreter“ genannt). Ein dynamisch gelinktes Programm startet nicht selbst. Der Kernel startet zuerst den Lader, der dann das Programm und seine Bibliotheken lädt. Liegt der Lader nicht an dem Pfad, der im Programm eingetragen ist, bricht der Start mit dieser Meldung ab.

Welchen Lader ein Programm erwartet, zeigt `file`:

```bash
file -L /pfad/zum/programm
# … interpreter /lib64/ld-linux-x86-64.so.2 …
```

Danach prüft man, ob es diese Datei gibt.

## Wo das vorkommt

- **Homebrew unter Linux** bringt einen eigenen Lader mit und trägt ihn fest ein: `/home/linuxbrew/.linuxbrew/lib/ld.so`. Ein Homebrew-Programm, das man über einen anderen Pfad erreicht, etwa in einem Container, startet nicht, solange der Lader nicht am eingetragenen Pfad liegt.
- Programme für eine **andere Architektur** oder eine **andere C-Bibliothek** (musl statt glibc) erwarten einen Lader, den das System nicht hat.

Statisch gelinkte Programme brauchen keinen Lader und sind davon nicht betroffen.

Getestet am 2026-12-16 auf Fedora 44: `file -L` zeigt für `/usr/bin/ls` den Lader `/lib64/ld-linux-x86-64.so.2`, für zoxide aus Homebrew `/home/linuxbrew/.linuxbrew/lib/ld.so`. In einem Fedora-Container, der das Homebrew-Verzeichnis nur unter `/run/host` sah, scheiterte zoxide mit der Meldung oben.

## Verbindungen

- [[Homebrew-Programme laufen in einer Toolbx über einen Symlink ins Host-Dateisystem]] – die Abhilfe im Homebrew-Fall
- [[Statisch gelinkte musl-Binaries sind unabhängig von der glibc-Version]] – Programme, die ohne Lader auskommen

## Quellen

- Eigener Test, 2026-12-14 und 2026-12-16
