# linux-backup-automation
Automatisiertes Backup- und Retention-Skript für Ubuntu Server (tar, find, cron)

## Funktionen
- **Komprimierte Archive:** Erstellung zeitgestempelter `.tar.gz`-Sicherungen unter `/var/backups/homelab`
- **Integritätsprüfung:** Validierung der Archivgröße direkt nach der Erstellung
- **Retention-Policy:** Automatische Bereinigung von Backups, die älter als 7 Tage sind (`find -mtime +7 -delete`)
- **Logging & Zeitsteuerung:** Protokollierung aller Durchläufe unter `/var/log/homelab-backup.log` und tägliche Ausführung per Cronjob (`02:00 Uhr`)

## Verwendung
```bash
git clone https://github.com/yilmaz-akalin/linux-backup-automation.git
cd linux-backup-automation
chmod +x backup.sh
sudo ./backup.sh
```

## Automatisierung (Cronjob)
```text
0 2 * * * /home/yilmaz/linux-backup-automation/backup.sh
```
