---
id: 202612241253
title: Befehle auf fremden Servern laufen über SSH mit geschlossenem stdin und Zeitgrenze
type: zettel
tags:
  - ssh
created: 2026-12-24
---

Auf einem Server, den man nicht selbst eingerichtet hat, weiß man nicht sicher, wie sich ein Programm verhält. Manches wartet nach einer Fehlbedienung still auf Eingaben. Läuft der Befehl über `ssh`, hängt dann die ganze Sitzung, ohne dass eine Meldung erscheint.

Dagegen helfen zwei Dinge: stdin schließen und eine Zeitgrenze setzen.

```bash
timeout 20 ssh server 'befehl' </dev/null
```

Mit geschlossenem stdin bekommt ein wartendes Programm sofort das Dateiende und bricht ab, meist mit einer Fehlermeldung. `timeout` beendet alles, was trotzdem zu lange dauert. Will man stdin erst auf dem Server schließen, etwa vor mehreren Befehlen hintereinander, setzt man `exec </dev/null;` an den Anfang der Befehlszeile.

Wichtig ist das vor allem, wenn ein KI-Agent die Befehle ausführt. Er sieht bei einem hängenden Programm nur eine Zeitüberschreitung, aber keinen Grund, und versucht es womöglich mehrmals.

## Verbindungen

- [[Bei Strato sind die PHP-Programme in usr-bin CGI-Binaries]] – ein Fall, in dem ein Programm still auf stdin wartet
- [[toolbox run führt jeden Befehl über eine Login-bash aus]] – ein anderer Fall, in dem stdin und ein fehlendes Terminal eine Rolle spielen
- [[Die SSH-Konfiguration gibt einer Verbindung einen Kurznamen]] – der Kurzname `server` im Beispiel

## Quellen

- Eigene Installation auf einem gemieteten Webspace, 2026-12-16
