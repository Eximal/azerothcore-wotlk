# Lokaler AzerothCore-Realm unter Windows

Diese Anleitung hält die Projektvision auf einen reproduzierbaren lokalen Realm ausgerichtet. Für Detailänderungen an CMake, Datenbankimport und Client-Daten gilt zusätzlich die [offizielle Windows-Installationsanleitung](https://www.azerothcore.org/wiki/windows-server-setup).

## 1. Entwicklungswerkzeuge

Installiere Visual Studio 2022 mit **Desktop development with C++**, aktuelle Windows SDK-Komponenten, CMake und Git. Boost und MySQL-Clientbibliotheken müssen zur MSVC-Architektur (x64) passen. Nutze Versionen aus dem offiziellen AzerothCore-Windows-Workflow; auf diesem Rechner ist die Boost-Abhängigkeit noch offen.

Öffne danach ein neues PowerShell-Fenster, damit Visual-Studio- und CMake-Pfade geladen sind.

## 2. Konfigurieren und bauen

Im Stammverzeichnis dieses Repositories:

```powershell
.\scripts\Build-Server.ps1
```

Das Skript konfiguriert CMake mit Visual Studio 2022, x64, RelWithDebInfo, statischen Scripts und Modulen und baut das Installationsziel. Bei eigener Build-Ordnerwahl:

```powershell
.\scripts\Build-Server.ps1 -BuildDirectory .\build -InstallDirectory .\install -Parallel 2
```

Bei einem fehlenden Paket bricht CMake ab und nennt die nicht gefundene Abhängigkeit. Erst wenn der Befehl erfolgreich endet, ist ein Build vorhanden. Die installierten Programme und Beispielkonfigurationen liegen im Installationsordner; die genaue Unterstruktur hängt von der AzerothCore-Version ab.

## 3. Client-Daten

AzerothCore verteilt keinen WoW-Client. Verwende eine passende, rechtmäßig bezogene Version 3.3.5a. Folge der offiziellen Anleitung für vorbereitete Daten oder für die Extractor-Werkzeuge. Die fertigen Ordner `dbc`, `maps`, `vmaps` und `mmaps` gehören in das Server-Data-Verzeichnis. Das Verzeichnis muss zur `DataDir`-Einstellung in `worldserver.conf` passen.

Keine Clientdateien oder extrahierten Spieldaten ins Git-Repository committen.

## 4. Datenbank

Installiere lokal MySQL oder MariaDB in einer zur AzerothCore-Version passenden Version. Verwende für den ersten lokalen Test einen eigenen Datenbankbenutzer mit Berechtigungen nur auf den drei Realm-Datenbanken. Verwende den Root-Account nicht im Serverbetrieb und binde MySQL nicht an eine öffentliche Schnittstelle.

Die erforderlichen Datenbanken und Tabellen werden nach der offiziellen AzerothCore-Anleitung eingerichtet beziehungsweise beim Serverstart aktualisiert. Prüfe die drei `DatabaseInfo`-Einträge in den Konfigurationen: Login/Auth, World und Characters. Zugangsdaten bleiben lokal in den nicht versionierten `.conf`-Dateien.

## 5. Konfiguration und Start

Kopiere `authserver.conf.dist` und `worldserver.conf.dist` aus dem Build-Installationsordner zu `authserver.conf` und `worldserver.conf`. Trage Datenbankzugangsdaten, `DataDir`, Realm-ID und lokale Bind-Adressen ein.

Starte dann in PowerShell aus dem Repository-Stamm:

```powershell
.\scripts\Start-LocalServer.ps1 -BinDirectory .\install\bin\RelWithDebInfo
```

Wenn deine Build-Konfiguration die Dateien anders ablegt, gib den tatsächlichen Ordner mit `-BinDirectory` an. Das Skript verlangt beide Serverprogramme, beide aktiven Konfigurationen sowie die vier Client-Datenordner. Es setzt keine Passwörter und erstellt keine Accounts.

Sobald Worldserver bereit ist, erstelle einen Testaccount in dessen Konsole mit dem AzerothCore-Kommando `account create <name> <passwort>`. Nutze ein eigenes starkes Passwort und bewahre es nicht im Repository oder in einem Issue auf. Der Client muss auf `127.0.0.1` zeigen; Realm-Name und Realm-Adresse folgen der offiziellen Datenbank-/Client-Anleitung.

## 6. Prüfen

- Authserver startet ohne Datenbank- oder Bind-Fehler.
- Worldserver importiert/aktualisiert die Datenbanken und meldet fehlende Daten nicht.
- `DataDir` enthält `dbc`, `maps`, `vmaps` und `mmaps`.
- Testaccount kann sich anmelden und einen Charakter erstellen.
- Ein zweiter Start funktioniert ebenfalls, ohne Daten neu zu initialisieren.

Öffne keine Ports nach außen, bevor lokale Anmeldung und Backups funktionieren. Für öffentliche Nutzung kommen getrennte Hosting- und Sicherheitsarbeiten hinzu.

