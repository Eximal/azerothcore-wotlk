# Projektfahrplan

Der Maßstab für Fortschritt ist ein laufender, überprüfter Realm. Jede Phase endet mit einem beobachtbaren Ergebnis.

## Phase 0 — Quellbasis

- [x] Eigenen Fork mit offiziellem AzerothCore-Quellbaum anlegen.
- [x] Arbeitszweig für die Eximal-Projektgrundlage anlegen.
- [x] Windows-Ablauf, Build- und Startskripte dokumentieren.

## Phase 1 — Reproduzierbarer Build

- [ ] Boost und übrige Windows-Abhängigkeiten mit MSVC 2022 passend bereitstellen.
- [ ] CMake-Konfiguration erfolgreich abschließen.
- [ ] RelWithDebInfo-Installationsbuild erfolgreich abschließen.
- [ ] Vorhandensein von `authserver.exe`, `worldserver.exe` und Beispielkonfigurationen bestätigen.

**Aktueller Blocker:** Auf dem bisherigen Windows-Setup erkennt CMake die vorhandene Boost/vcpkg-Installation nicht als vollständige Boost-Abhängigkeit. Der offizielle Boost-1.87-Installer endete dort mit Exitcode 5. Es gibt deshalb noch keinen verifizierten Server-Build.

## Phase 2 — Lokaler Realm

- [ ] MySQL/MariaDB lokal einrichten und drei Realm-Datenbanken initialisieren.
- [ ] Datenbankzugänge nur lokal konfigurieren.
- [ ] Rechtmäßig bereitgestellte 3.3.5a-Daten extrahieren und `DataDir` prüfen.
- [ ] Authserver und Worldserver starten und Logs auf Fehler prüfen.

## Phase 3 — Spielbarer Test

- [ ] Testaccount erstellen.
- [ ] Client auf `127.0.0.1` konfigurieren.
- [ ] Login, Realm-Auswahl, Charaktererstellung und Weltbeitritt verifizieren.
- [ ] Backup und Wiederherstellung der lokalen Datenbank dokumentieren.

## Phase 4 — Eigene Projektinhalte

Erst nach einem erfolgreichen Smoke-Test werden konkrete Custom-Features priorisiert. Kandidaten aus dem Projektziel: eigene Events, Quests, NPCs/Bosse, PvP-Regeln und GM-Werkzeuge. Neue Inhalte kommen bevorzugt als klar versionierte Module mit nachvollziehbaren Datenbankänderungen; Änderungen am AzerothCore-Upstream bleiben klein und begründet.

## Phase 5 — Betrieb und Community

Dashboard, Account-/Spielerverwaltung, Online-Statistiken, Monitoring, Updates und automatisierte Backups benötigen eigene Anforderungen und ein Hosting-Ziel. Ein öffentlicher Realm kommt erst nach Sicherheitsprüfung, getrennten Zugangsdaten, Firewall-/Portkonzept, Backups und Monitoring infrage.

