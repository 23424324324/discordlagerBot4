#!/bin/bash
# Backup-Skript für den Lager-Bot

# Konfiguration
BACKUP_DIR="$HOME/backups/lager-bot"
BOT_DIR="$HOME/bots/lager-bot"
DATE=$(date +%Y%m%d_%H%M%S)

# Backup-Verzeichnis erstellen
mkdir -p "$BACKUP_DIR"

# Bot stoppen
pm2 stop lager-bot

# Datenbank und Konfiguration sichern
tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" \
    -C "$BOT_DIR" \
    data/ \
    .env

# Bot wieder starten
pm2 start lager-bot

# Alte Backups löschen (älter als 7 Tage)
find "$BACKUP_DIR" -name "backup_*.tar.gz" -mtime +7 -delete

echo "Backup erstellt: backup_$DATE.tar.gz"