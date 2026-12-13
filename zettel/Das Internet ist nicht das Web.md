---
id: 202611271058
title: Das Internet ist nicht das Web
type: zettel
tags:
  - web/grundlagen
created: 2026-11-27
herkunft: 01-Courses/Training/BFD-Programs
---

Im Alltag werden beide Wörter gleich gebraucht, technisch sind es zwei Schichten:

- **Das Internet** ist das weltweite Netz der Netze. Rechner haben IP-Adressen, Pakete werden über Router weitergereicht, und das DNS übersetzt Namen wie `example.org` in Adressen – wie ein Postsystem mit Adressbuch. Es entstand aus dem ARPANET der späten 1960er Jahre.
- **Das World Wide Web** ist *eine* Anwendung, die auf dem Internet läuft. Es besteht aus Dokumenten in HTML, die über URLs adressiert und per HTTP abgerufen werden; der Browser stellt sie dar. Tim Berners-Lee entwarf es um 1990 am CERN.

Neben dem Web laufen über dasselbe Internet viele andere Dienste: E-Mail, SSH, Videotelefonie, Online-Spiele, Dateisynchronisation. Wer „das Internet ist ausgefallen“ sagt, meint deshalb oft nur, dass der Browser keine Seiten lädt – während etwa ein fehlerhaftes DNS die Ursache ist und das Netz selbst funktioniert.

## Verbindungen

- [[Web 3.0 und Web3 meinen zwei verschiedene Ideen]] – beide Begriffe beziehen sich auf das Web, nicht auf das Internet
- [[Ein script-Tag mit src ignoriert seinen Inhalt]] – ein Detail aus der Web-Schicht: wie JavaScript in ein HTML-Dokument kommt
- [[Ein VPN verbirgt die IP-Adresse, nicht den Fingerabdruck des Browsers]] – dieselbe Trennung bei der Frage, woran eine Seite Besucher erkennt
- [[Web und Browser]] – Strukturzettel zu diesem Thema
