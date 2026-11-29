---
id: 202611291546
title: GitHub nimmt für Git-Zugriffe kein Kontopasswort an
type: zettel
tags:
  - git/github
  - ssh
  - sicherheit
created: 2026-11-29
herkunft: 02-Tech/Git/Leitfaden zum Einrichten eines GitHub Repository.md
---

Seit dem 13. August 2021 akzeptiert GitHub bei Git-Operationen das Passwort des Kontos nicht mehr. Für `clone`, `pull` und `push` gibt es zwei Wege, die sich an der Adresse des Remotes unterscheiden.

| Adresse | Anmeldung |
|---|---|
| `https://github.com/KONTO/REPO.git` | Token anstelle des Passworts, meist von einem Credential-Helper geliefert |
| `git@github.com:KONTO/REPO.git` | SSH-Schlüssel, dessen öffentlicher Teil im Konto hinterlegt ist |

Von Hand legt man dafür ein **Personal Access Token** an. Ein Credential-Helper wie der Git Credential Manager oder die GitHub CLI erspart das Eintippen.

## SSH einrichten

```bash
ssh-keygen -t ed25519 -C "kommentar"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
```

Die Befehle sind für eine Bash geschrieben. Die Ausgabe von `cat` trägt man in den GitHub-Einstellungen unter „SSH and GPG keys“ ein. Weitergegeben wird nur diese `.pub`-Datei, nie der private Schlüssel. Eine Passphrase schützt ihn, falls die Datei in falsche Hände gerät.

Klappt die Anmeldung, antwortet der Test mit „You've successfully authenticated, but GitHub does not provide shell access.“ Der Befehl endet dabei trotzdem mit Exit-Code 1.

Ein vorhandenes Remote stellt man so um:

```bash
git remote set-url origin git@github.com:KONTO/REPO.git
```

## Verbindungen

- [[gh liefert Git das Token für HTTPS]] – der Weg über HTTPS ohne Abtippen eines Tokens
- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – hilft, wenn mehrere Schlüssel im Spiel sind
- [[Ein gepushtes Geheimnis muss man austauschen]] – gilt für Token und private Schlüssel

## Quellen

- GitHub-Blog: [Token authentication requirements for Git operations](https://github.blog/security/application-security/token-authentication-requirements-for-git-operations/)
- GitHub-Dokumentation: [About remote repositories](https://docs.github.com/en/get-started/git-basics/about-remote-repositories)
- GitHub-Dokumentation: [Testing your SSH connection](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
