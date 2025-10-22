# Hosting-Anleitung für den Lager-Bot

## Systemanforderungen
- Node.js 18 oder höher
- Weniger als 100MB RAM
- Linux/Unix-System (empfohlen)

## Installation auf dem Server

1. Node.js 18 installieren (falls noch nicht vorhanden):
```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
```

2. PM2 global installieren:
```bash
npm install -y pm2 -g
```

3. Bot-Dateien auf den Server kopieren:
```bash
# Erstelle Verzeichnis
mkdir -p ~/bots/lager-bot
cd ~/bots/lager-bot

# Kopiere diese Dateien vom lokalen System:
# - src/
# - package.json
# - ecosystem.config.js
# - .env
# - data/ (falls bereits Daten vorhanden sind)
```

4. Dependencies installieren:
```bash
npm install --production
```

5. Bot mit PM2 starten:
```bash
pm2 start ecosystem.config.js
```

6. Bot automatisch bei Server-Neustart starten:
```bash
pm2 save
pm2 startup
# Führe den angezeigten Befehl aus
```

## Wichtige PM2 Befehle
- `pm2 logs lager-bot` - Live-Logs anzeigen
- `pm2 stop lager-bot` - Bot stoppen
- `pm2 restart lager-bot` - Bot neustarten
- `pm2 monit` - Ressourcenverbrauch überwachen

## Sicherheitshinweise
1. Bewahren Sie den Bot-Token sicher auf
2. Setzen Sie Berechtigungen für das Verzeichnis:
```bash
chmod 700 ~/bots/lager-bot
chmod 600 ~/bots/lager-bot/.env
```

## RAM-Nutzung
- Der Bot ist auf maximal 100MB RAM begrenzt
- Bei Überschreitung wird er automatisch neugestartet
- Überwachen Sie die Nutzung mit `pm2 monit`

## Datenbankpfad
- Die SQLite-Datenbank wird in `./data/lager.db` gespeichert
- Stellen Sie sicher, dass das Verzeichnis existiert und beschreibbar ist
- Machen Sie regelmäßige Backups des `data`-Verzeichnisses