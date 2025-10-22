# Lager-Bot für Discord

Ein Discord-Bot für Lagerverwaltung und Geldsystem.

## Features
- Lagerverwaltung mit Ein- und Auslagerung
- Grüngeld- und Schwarzgeld-System
- Button-Interface
- Persistente SQLite-Datenbank

## Discloud Hosting
Der Bot ist für Discloud konfiguriert:
- RAM: 100MB (konfiguriert in discloud.config)
- Automatischer Neustart
- Persistente Datenbank im data/ Ordner

## Deployment auf Discloud
1. Installiere die Discloud VSCode Extension
2. Klicke auf das Discloud-Symbol in der Seitenleiste
3. Logge dich mit deinem Discloud-Account ein
4. Klicke auf "Upload Application"
5. Wähle das Projektverzeichnis
6. Warte auf die Bestätigung des erfolgreichen Uploads

## Wichtige Dateien
- `src/index.js` - Hauptbot-Code
- `src/deploy-commands.js` - Slash-Commands Registration
- `discloud.config` - Discloud-Konfiguration
- `.env` - Bot-Token und Konfiguration
- `data/` - Datenbankverzeichnis

## Nach dem Deploy
1. Überprüfe den Bot-Status im Discloud Dashboard
2. Kontrolliere die Logs auf Fehler
3. Teste die Slash-Commands im Discord

## Datenbank-Hinweise
Die SQLite-Datenbank wird automatisch im `data/` Ordner erstellt und ist persistent auf Discloud.
