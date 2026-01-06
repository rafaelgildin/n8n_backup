#!/bin/bash

# Monthly backup script for n8n
# Automatically detects project directory from script location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_DIR" || exit 1

# Set paths (relative to project)
WSL_FOLDER="data/backup"
# Use environment variable or default path
WINDOWS_FOLDER="${ONEDRIVE_BACKUP_PATH:-/mnt/c/Users/$USER/OneDrive/code/backup_wsl/backup_data}"

# Log file
LOG_FILE="$PROJECT_DIR/data/backup/backup.log"
mkdir -p "$(dirname "$LOG_FILE")"

# Log function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "Starting monthly backup..."
log "Project directory: $PROJECT_DIR"
log "OneDrive folder: $WINDOWS_FOLDER"

# Stop containers
log "Stopping containers..."
docker-compose down >> "$LOG_FILE" 2>&1

# Backup postgres_railway_data
log "Backing up postgres_railway_data..."
docker run --rm -v postgres_railway_data:/source -v "$(pwd)/$WSL_FOLDER:/backup" alpine tar -czf /backup/postgres_railway_backup.tar.gz -C /source . >> "$LOG_FILE" 2>&1

# Backup n8n_postgres_railway_data
log "Backing up n8n_postgres_railway_data..."
docker run --rm -v n8n_postgres_railway_data:/source -v "$(pwd)/$WSL_FOLDER:/backup" alpine tar -czf /backup/n8n_railway_backup.tar.gz -C /source . >> "$LOG_FILE" 2>&1

# Start containers again
log "Starting containers..."
docker-compose up -d >> "$LOG_FILE" 2>&1

# Copy to OneDrive
log "Copying backups to OneDrive..."
rm -f "$WINDOWS_FOLDER"/*.tar.gz
cp "$WSL_FOLDER"/*.tar.gz "$WINDOWS_FOLDER/" 2>> "$LOG_FILE"

# Cleanup local backups
rm -f "$WSL_FOLDER"/*.tar.gz

log "Backup completed successfully!"