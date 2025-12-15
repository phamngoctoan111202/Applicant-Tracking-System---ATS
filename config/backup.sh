#!/bin/bash

# ============================================================================
# ATS Database Backup Script
# ============================================================================
# Usage: ./config/backup.sh
# This script creates a backup of the PostgreSQL database
# Backups are stored in: postgres/backups/backup-YYYY-MM-DD-HH-MM-SS.sql
# ============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
BACKUP_DIR="postgres/backups"
BACKUP_RETENTION_DAYS=30
DB_USER="nocodb_user"
DB_NAME="nocodb_ats_db"
CONTAINER_NAME="nocodb-ats-postgres"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Generate backup filename with timestamp
TIMESTAMP=$(date +"%Y-%m-%d-%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup-$TIMESTAMP.sql"
BACKUP_COMPRESSED="$BACKUP_FILE.gz"

echo -e "${YELLOW}[INFO]${NC} Starting database backup..."
echo -e "${YELLOW}[INFO]${NC} Database: $DB_NAME"
echo -e "${YELLOW}[INFO]${NC} Backup file: $BACKUP_COMPRESSED"

# Check if Docker container is running
if ! docker ps | grep -q "$CONTAINER_NAME"; then
    echo -e "${RED}[ERROR]${NC} PostgreSQL container '$CONTAINER_NAME' is not running"
    echo "Start services with: docker-compose up -d"
    exit 1
fi

# Perform backup
echo -e "${YELLOW}[INFO]${NC} Dumping database..."
docker exec "$CONTAINER_NAME" pg_dump -U "$DB_USER" -d "$DB_NAME" > "$BACKUP_FILE"

if [ $? -ne 0 ]; then
    echo -e "${RED}[ERROR]${NC} Backup failed!"
    rm -f "$BACKUP_FILE"
    exit 1
fi

# Compress backup
echo -e "${YELLOW}[INFO]${NC} Compressing backup..."
gzip "$BACKUP_FILE"

if [ $? -ne 0 ]; then
    echo -e "${RED}[ERROR]${NC} Compression failed!"
    rm -f "$BACKUP_FILE"
    exit 1
fi

# Check file size
FILE_SIZE=$(du -h "$BACKUP_COMPRESSED" | cut -f1)

# Remove old backups (older than BACKUP_RETENTION_DAYS)
echo -e "${YELLOW}[INFO]${NC} Cleaning up old backups (keeping last $BACKUP_RETENTION_DAYS days)..."
find "$BACKUP_DIR" -name "backup-*.sql.gz" -mtime +$BACKUP_RETENTION_DAYS -delete

echo -e "${GREEN}[SUCCESS]${NC} Backup completed!"
echo -e "${GREEN}[SUCCESS]${NC} File: $BACKUP_COMPRESSED (Size: $FILE_SIZE)"
echo ""
echo "To restore this backup, use:"
echo "  gunzip $BACKUP_COMPRESSED"
echo "  docker exec -i $CONTAINER_NAME psql -U $DB_USER -d $DB_NAME < $BACKUP_FILE"
echo ""
