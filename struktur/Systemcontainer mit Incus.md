---
id: 202611291711
title: Systemcontainer mit Incus
type: struktur
tags:
  - container/incus
created: 2026-11-29
---

Systemcontainer verstehen, Incus auf einem image-basierten Fedora einrichten und im Alltag benutzen. Die Beispiele sind mit Blick auf Fedora Atomic ausgewählt. Die Einrichtung dort ist noch nicht erprobt. Die Grundlagen zu Containern stehen unter [[Virtualisierung und Container]].

## Einordnen

- [[Ein Systemcontainer verhält sich wie ein kleiner Linux-Rechner]] – wodurch er sich vom Anwendungscontainer unterscheidet
- [[Incus verwaltet Container und virtuelle Maschinen mit einem Werkzeug]] – die ersten Befehle und die Herkunft

## Einrichten

- [[Incus braucht auf Fedora Atomic ein zusätzliches Paket und eine Firewall-Freigabe]] – Installation und `firewalld` (Entwurf)
- [[Wer Incus voll steuern darf, braucht dasselbe Vertrauen wie root]] – Gruppen und Zugriff über das Netz
- [[Docker auf demselben Host kann Incus-Instanzen vom Netz trennen]] – wenn beide nebeneinander laufen

## Benutzen

- [[Incus-Profile bündeln Einstellungen, und das spätere gewinnt]] – Vorlagen und Ressourcengrenzen
- [[Ein eingehängtes Host-Verzeichnis braucht in Containern passende Benutzer-IDs]] – Dateien teilen
- [[Ein Proxy-Gerät macht den Port einer Instanz über den Host erreichbar]] – Dienste erreichbar machen
- [[Ein Snapshot ist noch keine Sicherung]] – zurücksetzen, kopieren und wirklich sichern
