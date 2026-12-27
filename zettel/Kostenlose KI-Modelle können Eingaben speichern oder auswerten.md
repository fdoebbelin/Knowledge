---
id: 202612270728
title: Kostenlose KI-Modelle können Eingaben speichern oder auswerten
type: zettel
tags:
  - ki/sicherheit
created: 2026-12-27
---

Ein KI-Modell zu betreiben kostet Geld. Bietet ein Dienst eines kostenlos an, lohnt die Frage, was der Anbieter davon hat. Häufig sind es Rückmeldungen und Nutzungsdaten, mit denen er das Modell verbessert.

Für Coding-Agenten wiegt das schwer: Sie schicken nicht nur die Frage mit, sondern auch Dateien aus dem Projekt. In einer Notizsammlung sind das womöglich private Notizen.

Entscheidend ist das **einzelne Modell**, nicht der Dienst. OpenCode zeigt das deutlich (Stand Dezember 2026): Für die meisten Modelle gilt, dass Eingaben weder gespeichert noch zum Training genutzt werden. Unter den kostenlosen gibt es Ausnahmen. Bei einigen Modellen von NVIDIA wird die Nutzung protokolliert, und persönliche oder vertrauliche Daten soll man ausdrücklich nicht eingeben. Andere kostenlose Modelle geben dieselbe Zusage wie die bezahlten.

Vor dem ersten Einsatz klärt man drei Fragen:

1. Werden Eingaben gespeichert, und wie lange?
2. Werden sie zum Training oder zur Verbesserung genutzt?
3. In welchem Land stehen die Server?

Solche Angebote sind oft befristet, und die Bedingungen ändern sich. Die Antwort von vor drei Monaten gilt nicht unbedingt noch.

## Verbindungen

- [[Lokale Modellserver sprechen die OpenAI-API]] – der Weg, bei dem die Daten den Rechner nicht verlassen
- [[RAG gibt dem Modell passende Textstellen aus den eigenen Dokumenten mit]] – auch dort gehen eigene Texte an das Modell
- [[Ein KI-Agent bekommt nur die Rechte, die seine Aufgabe braucht]] – was der Agent nicht lesen darf, kann er nicht verschicken

## Quellen

- OpenCode: [Zen, Abschnitt „Privacy“](https://opencode.ai/docs/zen/)
