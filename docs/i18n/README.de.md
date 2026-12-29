<div align="center">

![KI-generiertes Projektcover für Universal Control Reconnect](../assets/github-cover.png)

# Universal Control Reconnect

**Stellen Sie nicht reagierende Universal-Control-Verbindungen unter macOS mit einem Klick wieder her.**

[![Tests](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![Neuestes Release](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS-ZIP herunterladen](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![Lizenz: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

Eine native macOS-App für die Menüleiste, die nur den Hauptschalter von Universal Control zurücksetzt und überprüft, ob tatsächlich eine Sitzung zur gemeinsamen Zeigerverwendung entsteht. Bluetooth- oder P2P-Bereitschaft wird nicht fälschlich als erfolgreiche Verbindung gemeldet.

![KI-generierte Konzeptdarstellung des Universal Control Reconnect-Menüs](../assets/app-preview.png)

<p align="center"><sub>KI-generierte Konzeptdarstellung, kein echter Screenshot. Alle Gerätenamen und angezeigten Daten sind fiktiv.</sub></p>

## Funktionen

- Wiederverbindung mit einem Klick über die Menüleiste.
- Native Automatisierung der Bedienungshilfen ohne simulierte Maus- oder Tastatureingaben.
- Ändert nur die Option, mit der Zeiger und Tastatur zwischen nahe gelegenen Macs oder iPads wechseln dürfen; die beiden anderen Optionen bleiben unverändert.
- Erfordert sowohl `TargetConnect` als auch einen nicht leeren `Connected Devices IDS`-Eintrag.
- Keine fest codierten Gerätenamen oder IDs, keine Drittanbieterabhängigkeiten, Netzwerkanfragen, Analysen oder privaten Bluetooth-APIs.
- Registriert sich als Anmeldeobjekt für den Start bei der Anmeldung.

## Voraussetzungen

- macOS 13 oder neuer.
- Geräte, die Universal Control unterstützen und die Apple-Systemvoraussetzungen erfüllen.
- Zugriff der App auf Bedienungshilfen.
- Apple-Befehlszeilen-Entwicklerwerkzeuge und Swift 5.9 oder neuer zum Kompilieren.

## Schnellstart

**[Neuestes macOS-Release herunterladen](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

Zum Kompilieren aus dem Quellcode:

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

Das Skript führt Unit-Tests und einen Release-Build aus, erstellt `dist/通用控制重连.app`, legt die Lizenz bei, wendet eine Ad-hoc-Signatur an, überprüft sie und öffnet die App.

Nur kompilieren, ohne zu starten:

```sh
OPEN_APP=0 ./build-app.sh
```

Erlauben Sie der App beim ersten Wiederverbinden den Zugriff unter **Systemeinstellungen → Datenschutz & Sicherheit → Bedienungshilfen**.

## Funktionsweise

1. Schaltet den Universal-Control-Hauptschalter aus, wartet 1,5 Sekunden und schaltet ihn wieder ein.
2. Prüft bis zu 60 Sekunden lang aktuelle lokale Universal-Control-Protokolle.
3. Meldet Erfolg nur bei `TargetConnect` und einer nicht leeren Liste verbundener Geräte.

Falls keine neue Sitzung erkannt wird, bewegen Sie den Zeiger über den Bildschirmrand in Richtung des anderen Geräts. Das Zurücksetzen allein wird nie als bestätigte Verbindung gemeldet.

## Datenschutz und Sicherheit

Alle Vorgänge laufen lokal auf Ihrem Mac. Die App liest mit `/usr/bin/log show` aktuelle lokale Protokolle und steuert die betreffenden Einstellungen über APIs der Bedienungshilfen. Protokolle, Einstellungen und Geräteinformationen werden nicht übertragen.

Das Build-Skript erzeugt eine **Ad-hoc-signierte** App, keine Developer-ID-signierte oder notarisierte Distribution. Öffentliche Binärversionen sollten ein geeignetes Apple-Developer-Signatur- und Notarisierungsverfahren verwenden.

Dieses Projekt ist weder mit Apple verbunden noch von Apple unterstützt. Universal Control, Mac, iPad und macOS sind Marken von Apple Inc.

## FAQ

### Warum ist der Zugriff auf Bedienungshilfen erforderlich?

Damit die App den Universal-Control-Hauptschalter in den Systemeinstellungen finden und bedienen kann. Mausbewegungen oder Tastatureingaben werden nicht injiziert.

### Werden Bluetooth, VPN oder Netzwerkeinstellungen geändert?

Nein. Die aktuelle Implementierung setzt nur den Hauptschalter zurück und liest lokale Universal-Control-Protokolle.

## Entwicklung

```sh
swift test
swift build -c release
```

Der Integrationstest mit echtem Zurücksetzen wird standardmäßig übersprungen, da er eine echte Systemeinstellung ändert. Lesen Sie vor der Aktivierung den [Leitfaden für Beiträge](../../CONTRIBUTING.md).

Die englische Dokumentation ist maßgeblich. Verbesserungen und neue Übersetzungen unter `docs/i18n/` sind willkommen.

## Mitwirken und Unterstützung

- Lesen Sie den [Leitfaden für Beiträge](../../CONTRIBUTING.md).
- Melden Sie Fehler über das [Bug-Meldeformular](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml).
- Schlagen Sie Funktionen über das [Formular für Funktionswünsche](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml) vor.
- Lesen Sie die [Sicherheitsrichtlinie](../../SECURITY.md), den [Verhaltenskodex](../../CODE_OF_CONDUCT.md), das [Änderungsprotokoll](../../CHANGELOG.md), den [Veröffentlichungsprozess](../RELEASING.md) und die [Repository- und Commit-Regeln](../REPOSITORY.md).
- Geben Sie reproduzierbare Schritte und Testergebnisse an, entfernen Sie jedoch persönliche Gerätenamen, Kennungen und private Protokolle.

## Lizenz

Ab **v1.0.1** wird das Projekt unter der [MIT + NO CLAUDE License (MITNC-1.0)](../../LICENSE) bereitgestellt. Dies ist eine *Source-Available*-Lizenz, keine von der OSI anerkannte Open-Source-Lizenz. Versionen bis einschließlich **v1.0.0** bleiben unter der MIT-Lizenz.

Lizenztext: [fixierter MITNC-1.0-Text in the-shop/mitnc](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE).
