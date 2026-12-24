---
id: 202612241605
title: Ein neuer Benutzer im Image fehlt auf Rechnern mit geänderter passwd
type: zettel
tags:
  - linux/atomic
created: 2026-12-24
---

Installiert man beim Bau eines bootc-Images ein Paket mit eigenem Dienstbenutzer, landet dieser oft in `/etc/passwd` des Images. Auf einem frisch installierten Rechner ist er da. Auf einem **bestehenden** Rechner kann er fehlen, und der Dienst startet nicht.

Der Grund ist die Behandlung von `/etc` beim Update. Dateien werden als Ganzes betrachtet: Ist `/etc/passwd` auf dem Rechner verändert, etwa durch einen angelegten Benutzer, bleibt die örtliche Fassung. Neue Zeilen aus dem Image kommen nicht hinzu. Sie stehen nur in `/usr/etc/passwd`.

## Zwei Auswege

**sysusers.d** empfiehlt die bootc-Dokumentation. Der Benutzer wird nicht beim Bau, sondern beim Start auf dem Rechner angelegt:

```text
# /usr/lib/sysusers.d/beispiel.conf
u beispiel - "Beispieldienst" /var/lib/beispiel
```

Die Benutzer-ID kann dabei je Rechner verschieden ausfallen. Dateien, die dem Benutzer gehören, sollten deshalb nicht im Image liegen.

**nss-altfiles** nutzen die von rpm-ostree gebauten Fedora-Images. Eine zweite Benutzerliste liegt unter `/usr/lib/passwd` und kommt mit jedem Update neu. Dass sie gelesen wird, zeigt `altfiles` in dieser Zeile:

```bash
grep '^passwd' /etc/nsswitch.conf      # passwd:     files altfiles systemd
```

Im Containerfile lässt sich der neue Eintrag dorthin verschieben, für die Gruppe ebenso nach `/usr/lib/group`. `getent passwd <name>` findet ihn an beiden Orten. Werkzeuge wie `usermod` arbeiten dagegen nur mit den Dateien unter `/etc`.

Der zweite Weg ist mit dem Dienstbenutzer eines Anmeldebildschirms auf Fedora 45 im Einsatz. Dass der Benutzer ohne ihn wirklich fehlt, sagt die Dokumentation; ausprobiert wurde es nicht.

## Verbindungen

- [[bootc aktualisiert das Betriebssystem als Container-Image]] – das Zusammenführen von `/etc`
- [[Neue Verzeichnisse unter var legt man auf Image-Systemen mit tmpfiles.d an]] – dasselbe Problem mit Verzeichnissen
- [[Eine tmpfiles-Regel verlinkt Konfiguration aus dem Image nach var]] – dasselbe Problem mit Konfiguration

## Quellen

- Handbuchseite `bootc-users-and-groups(7)`
- Handbuchseite `sysusers.d(5)`
- Eigene Beobachtung auf Fedora 45, 2026-12-22 und 2026-12-24
