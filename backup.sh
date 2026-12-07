#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="/var/backups/homelab"
SOURCES=("/etc" "/home/yilmaz/ubuntu-server-hardening")
RETENTION_DAYS=7
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="/var/log/homelab-backup.log"

log() {
    echo "[$(date +"%Y-%m-%d %H:%M:%S")] $1" | tee -a "$LOG_FILE"
}

mkdir -p "$BACKUP_DIR"

log "Starte Backup nach $ARCHIVE"
tar -czf "$ARCHIVE" "${SOURCES[@]}" 2>/dev/null || true

if [ ! -s "$ARCHIVE" ]; then
    log "FEHLER: Archiv wurde nicht erstellt oder ist leer!"
    exit 1
fi

ARCHIVE_SIZE=$(du -h "$ARCHIVE" | cut -f1)
log "Backup erfolgreich erstellt ($ARCHIVE_SIZE)."

DELETED_COUNT=$(find "$BACKUP_DIR" -name "backup_*.tar.gz" -type f -mtime +$RETENTION_DAYS -print -delete | wc -l)
log "Bereinigung abgeschlossen: $DELETED_COUNT alte(s) Backup(s) älter als $RETENTION_DAYS Tage entfernt."
