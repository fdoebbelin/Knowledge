---
id: 202612270744
title: Ähnliche Embeddings bedeuten gleiches Thema, nicht gleiche Aussage
type: zettel
tags:
  - ki
created: 2026-12-27
---

Ein **Embedding** ist eine Zahlenreihe, die die Bedeutung eines Textes als Punkt in einem Raum festhält. Liegen zwei Punkte nah beieinander, handeln die Texte von Ähnlichem. Darauf beruht die semantische Suche: Sie findet „Rechner startet nicht“ auch dann, wenn in der Notiz „PC bootet nicht“ steht.

Nah heißt aber nur **thematisch** nah. „Das Medikament hilft bei Kopfschmerzen“ und „Das Medikament hilft nicht bei Kopfschmerzen“ haben fast alles gemeinsam und widersprechen sich doch. Eine Untersuchung ließ Suchmodelle zwei Dokumente ordnen, die sich nur durch eine Verneinung unterscheiden. Die meisten waren nicht besser als der Zufall. Modelle, die Anfrage und Dokument getrennt in Vektoren umwandeln, gehörten zu den schwächsten.

Daraus folgt für die Praxis:

- Ein Treffer ist ein **Fundort**, keine Bestätigung. Ob die Stelle zustimmt oder widerspricht, muss jemand lesen.
- Wo es darauf ankommt, sortiert ein zweites Modell die Treffer nach (*Reranking*). In der Untersuchung schnitten Modelle, die Anfrage und Dokument gemeinsam lesen, am besten ab.
- Vergleichbar sind nur Vektoren aus **demselben Raum**. Wer das Embedding-Modell wechselt, baut den ganzen Index neu.

Die Aussagen zur Verneinung folgen der genannten Studie, die Beispielsätze sind ausgedacht und nicht gemessen.

## Verbindungen

- [[RAG gibt dem Modell passende Textstellen aus den eigenen Dokumenten mit]] – dort entscheidet diese Suche, was das Modell zu sehen bekommt
- [[Eine NPU beschleunigt Inferenz nur mit eigens übersetzten Modellen]] – Embeddings sind eine Aufgabe, die zu solcher Hardware passt

## Quellen

- Weller u. a.: [NevIR – Negation in Neural Information Retrieval](https://arxiv.org/abs/2305.07614)
- Sentence Transformers: [Semantic Search](https://www.sbert.net/examples/sentence_transformer/applications/semantic-search/README.html)
