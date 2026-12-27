---
id: 202611262032
title: Entwickeln auf Fedora Atomic
type: struktur
tags:
  - linux/atomic
created: 2026-11-26
---

Wie man auf einem unveränderlichen Fedora entwickelt, ohne das Basisimage anzufassen: Werkzeuge im Home, Build-Abhängigkeiten im Toolbx-Container, Auslieferung als Flatpak. Am besten von oben nach unten lesen – vom System über den Container bis zum fertigen Paket.

## Das System

- [[Image-basierte Fedora-Varianten tauschen das System als Ganzes]] – das Grundprinzip
- [[Ein image-basiertes System lässt sich als Fertighaus erklären]] – das Grundprinzip ohne Fachbegriffe
- [[Auf Fedora Atomic entscheidet die Art der Software über ihren Ort]] – Flatpak, Home, Toolbx oder Basisabbild
- [[Flatpak-Quellen gibt es systemweit oder je Benutzer]] – Programme mit Oberfläche beziehen
- [[Flatpaks brauchen auf Fedora Sway Atomic einen eigenen Update-Timer]] – Programme aktuell halten, denn das Systemupdate tut es nicht
- [[Eine einzelne Flatpak-App kann eine ganze Laufzeitumgebung festhalten]] – warum ein kleines Programm viel Platz belegen kann
- [[Ein Flatpak-Programm braucht für Wayland den passenden Socket]] – wenn ein Programm kein Fenster zeigt oder über XWayland läuft
- [[Eigene Sway-Einstellungen gehören ins Home und nicht unter usr]] – Anpassungen, die Updates überstehen
- [[Auf Fedora Atomic ist das Verzeichnis home ein Symlink]] – warum Pfade auf Host und im Container verschieden aussehen
- [[Auf Fedora Atomic hat jedes Deployment ein eigenes Verzeichnis etc]] – zwei Systemstände, zwei Konfigurationen
- [[Ein angepinntes Deployment bleibt bei Updates erhalten]] – den alten Stand vor einem großen Wechsel sichern
- [[Fedora 45 legt seine Paketquellen unter usr-share ab]] – warum `/etc/yum.repos.d` leer sein kann
- [[Eine tmpfiles-Regel verlinkt Konfiguration aus dem Image nach var]] – Vorgaben im eigenen Image mitliefern
- [[Ein neuer Benutzer im Image fehlt auf Rechnern mit geänderter passwd]] – Dienstbenutzer im eigenen Image mitliefern
- [[Gelayerte Pakete liest man aus rpm-ostree aus, statt sie aufzuzählen]] – wie man das Basisimage wieder sauber bekommt
- [[Ein transient installiertes Paket verschwindet aus usr, aber nicht aus etc und var]] – ein Werkzeug ausprobieren, ohne zu layern

## Toolbx: Entwickeln im Container

- [[Toolbx teilt mit dem Host nur das Home-Verzeichnis]] – die Grundregel, aus der fast alles andere folgt
- [[Toolbx ist keine Sandbox]] – was Toolbx trennt und was nicht
- [[Ein Toolbx-Container benutzt das Netz des Hosts]] – Entwicklungsserver ohne Portweiterleitung erreichen
- [[Eine Markerdatei zeigt an, dass die Shell im Toolbx-Container läuft]] – eine gemeinsame Konfiguration für Host und Container
- [[Toolbx übernimmt die Login-Shell vom Host]] – warum `chsh` im Container nicht hält
- [[toolbox run führt jeden Befehl über eine Login-bash aus]] – warum Skripte und Agenten an einer interaktiven `.bashrc` scheitern
- [[Rust-Toolchains lassen sich je Container trennen]] – die geteilte Toolchain als typische Falle
- [[Homebrew-Programme laufen in einer Toolbx über einen Symlink ins Host-Dateisystem]] – Werkzeuge vom Host im Container nutzen, ohne sie doppelt zu installieren
- [[Das Init-Skript von Starship enthält den festen Pfad des Programms]] – warum der Prompt aus dem Basisabbild im Container fehlt
- [[Eine Änderung an einer Toolbx probiert man in einem Wegwerf-Container aus demselben Image aus]] – erst gefahrlos ausprobieren, dann im echten Container umsetzen

## Werkzeuge im Home

- [[Statisch gelinkte musl-Binaries sind unabhängig von der glibc-Version]] – ein Binary für alle Umgebungen
- [[Versionsverzeichnis und Symlink machen Updates umkehrbar]] – Installieren ohne Paketmanager
- [[In Nushell ist PATH eine Liste]] – Umgebung einrichten in Nushell
- [[Nushell-Befehle verdecken gleichnamige Programme]] – wann das `^` nötig ist
- [[In interpolierten Nushell-Strings sind runde Klammern Code]] – die Falle beim Filtern mit Mustern
- [[Ein Befehl, der früh aufhört zu lesen, lässt mit pipefail die Pipe scheitern]] – ein Stolperstein beim Download-Skript

## Ausliefern als Flatpak

- [[Gebaut wird gegen dieselbe Umgebung, in der später gelaufen wird]] – die zentrale Regel fürs Ausliefern
- [[Die Rust-Erweiterung der Flatpak-SDK muss zur Freedesktop-Basis passen]] – die passende Version finden
- [[Ein lokales Flatpak-Repo trennt das Bauen vom Installieren]] – bauen, installieren und aktualisieren wie bei der späteren Verteilung

## Tauri auf Fedora Atomic

Hier steht nur, was für dieses System wichtig ist. Den ganzen Lesepfad zeigt [[Desktop-Apps mit Tauri]].

- [[withGlobalTauri macht Tauri ohne Bundler nutzbar]] – Tauri mit `cargo` allein
- [[cargo tauri init nennt das Cargo-Paket app]] – der Binärname, der erst beim Paketieren auffällt
- [[AppImages lassen sich in Toolbx nicht bauen]] – warum Flatpak statt AppImage

## Quellen

- [[Von der leeren Toolbx zur installierten Flatpak-App]] – der Leitfaden, aus dem diese Zettel stammen
