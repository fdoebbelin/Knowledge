---
id: 202612271229
title: Ein öffentliches Repository ohne Lizenz darf man ansehen, aber nicht weiterverwenden
type: zettel
tags:
  - git/github
created: 2026-12-27
---

Öffentlich heißt auf GitHub nicht frei. Fehlt eine Lizenz, gilt das gewöhnliche Urheberrecht: Alle Rechte bleiben beim Urheber. Niemand darf den Code vervielfältigen, weitergeben oder daraus etwas Eigenes machen.

Erlaubt ist nur, was die Nutzungsbedingungen von GitHub ohnehin vorsehen: Andere GitHub-Nutzer dürfen das Repository **ansehen und forken**. Den Code in ein eigenes Projekt übernehmen dürfen sie damit nicht. Vorsichtige Entwickler und Firmen lassen solche Repositorys deshalb oft ganz liegen.

## Welche Lizenz

- **MIT**: kurz und freizügig. Die einzige Bedingung ist, Copyright-Hinweis und Lizenztext zu erhalten. Der übliche Fall, wenn man einfach teilen will.
- **Apache 2.0**: ebenso freizügig, dazu räumen Beitragende ausdrücklich Rechte an ihren Patenten ein. Sinnvoll, wenn Patente eine Rolle spielen könnten.
- **GPL**: Wer eine veränderte Fassung weitergibt, muss sie ebenfalls unter die GPL stellen. Nur wählen, wenn genau das gewollt ist.

## Nachträglich hinzufügen

Im Repository „Add file“ → „Create new file“ und als Namen `LICENSE` eingeben. Dann erscheint „Choose a license template“ mit fertigen Lizenztexten.

Das ist keine Rechtsberatung, sondern die Darstellung von GitHub und choosealicense.com, geprüft am 2026-12-27.

## Verbindungen

- [[gh repo create legt ein neues Repository an und klont es sofort]] – beim Anlegen lässt sich die Lizenz gleich mitgeben
- [[Einen Fork bringt man über das upstream-Remote auf Stand]] – Forken ist das, was GitHub auch ohne Lizenz erlaubt

## Quellen

- GitHub-Dokumentation: [Licensing a repository](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository), [Adding a license to a repository](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/adding-a-license-to-a-repository)
- [choosealicense.com – Licenses](https://choosealicense.com/licenses/)
