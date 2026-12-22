---
id: 202612221434
title: BRAT lädt die Plugin-Dateien einzeln aus dem Release
type: zettel
tags:
  - wissensmanagement
created: 2026-12-22
---

**BRAT** ist eine Obsidian-Erweiterung, die andere Erweiterungen direkt aus einem GitHub-Repository installiert und aktuell hält. Damit testet man Vorabversionen oder verteilt eine eigene Erweiterung, die nicht im offiziellen Verzeichnis steht.

BRAT nimmt die Dateien aus dem **Release**, und zwar jede für sich. Am Release müssen einzeln hängen:

- `manifest.json`
- `main.js`
- `styles.css`, falls vorhanden

Ein ZIP mit denselben Dateien genügt nicht. BRAT sieht nicht hinein und meldet, es finde kein Manifest. Nachreichen lassen sich die Dateien so:

```bash
gh release view 1.0.6 --json assets -q '.assets[].name'
gh release upload 1.0.6 manifest.json main.js styles.css
```

## Weitere Stolperstellen

- **Entwurf:** Ein Release im Entwurfsstatus ist nicht öffentlich. `gh release edit 1.0.6 --draft=false` veröffentlicht es.
- **Version:** Der Tag und `version` im Manifest sollen gleich sein. Weichen sie ab, richtet sich BRAT nach dem Tag; Obsidian selbst verlangt, dass sie übereinstimmen.
- **Fork einer Erweiterung:** Er braucht im Manifest eine eigene `id`. Sonst benutzen Original und Fork denselben Ordner unter `.obsidian/plugins/`.

## Verbindungen

- [[In einem Fork sind GitHub Actions zunächst ausgeschaltet]] – warum das Release eines Forks oft nicht von selbst entsteht
- [[Meta Bind verbindet Eingabefelder mit den Eigenschaften einer Notiz]] – ein Beispiel für eine Erweiterung

## Quellen

- BRAT: [Developer Guide](https://github.com/TfTHacker/obsidian42-brat/blob/main/BRAT-DEVELOPER-GUIDE.md)
