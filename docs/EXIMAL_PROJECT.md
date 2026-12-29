# Eximal Azeroth Realm

**Eximal × Jakaral United · Build in Public · Develop independently**

Dieses Repository ist die Entwicklungsbasis für einen lokalen AzerothCore-Realm (Wrath of the Lich King, 3.3.5a). AzerothCore bleibt das Upstream-Fundament. Eigene Module, Konfigurationen und Betriebswerkzeuge kommen in klar abgegrenzte Projektdateien hinzu; Änderungen am Core werden nur mit konkretem Bedarf vorgenommen.

## Zielbild

Aus der Quellbasis entsteht schrittweise eine reproduzierbare, lokal spielbare Serverumgebung:

`GitHub → Quellcode → Build → Client-Daten → Datenbank → Authserver → Worldserver → Realm → eigene Inhalte`

Der erste belastbare Meilenstein ist ein sauberer lokaler Login und ein spielbarer Realm. Eigene Bosse, Quests, Events, Verwaltungs-Dashboard und öffentliche Infrastruktur folgen erst auf diesem funktionierenden Fundament.

## Jetzt verfügbar

- Vollständiger offizieller AzerothCore-Quellbaum in diesem Fork.
- [Windows-Lokalsetup](WINDOWS_LOCAL_REALM.md) für Build, Konfiguration, Daten und Start.
- [Build-Skript](../scripts/Build-Server.ps1) für reproduzierbare CMake-Schritte.
- [Startskript](../scripts/Start-LocalServer.ps1) mit Vorabprüfungen für Programme, Konfiguration und Client-Daten.
- [Projektfahrplan](ROADMAP.md) mit überprüfbaren Meilensteinen.

## Voraussetzungen und ehrlicher Status

Der Build benötigt Visual Studio 2022 C++ Build Tools, CMake, Git, Boost und MySQL-Clientbibliotheken. Der lokale Entwicklungsrechner hat Visual Studio und CMake; die Boost-Abhängigkeit ist dort noch nicht sauber aufgelöst. Das Setup-Skript zeigt den echten CMake-Fehler an, statt einen erfolgreichen Build vorzutäuschen.

Die Client-Daten müssen aus einer passenden, rechtmäßig bezogenen WoW-3.3.5a-Installation stammen oder gemäß der offiziellen AzerothCore-Anleitung bereitgestellt werden. Dieses Repository enthält keinen WoW-Client und keine extrahierten Spiel-Daten.

## Einstieg

1. Folge [Windows-Lokalsetup](WINDOWS_LOCAL_REALM.md).
2. Konfiguriere den Build mit `scripts/Build-Server.ps1`.
3. Lege Client-Daten nach der offiziellen Anleitung ab und setze `DataDir`.
4. Trage lokale Datenbank-Zugangsdaten in die erzeugten Konfigurationen ein. Zugangsdaten gehören nicht ins Git-Repository.
5. Starte Authserver und Worldserver mit `scripts/Start-LocalServer.ps1`.
6. Arbeite die Prüfpunkte in [ROADMAP.md](ROADMAP.md) ab.

## Sicherheit

Der erste Meilenstein ist lokal. MySQL bleibt an localhost gebunden; keine Datenbankports werden ins Internet geöffnet. Öffentlichen Betrieb planen wir erst mit eigenem Hosting, Firewall-Konzept, Backups, Monitoring und separatem Dienstkonto.

