#!/bin/bash

# Database Backup Script
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p $BACKUP_DIR

echo "💾 Creating database backup..."
docker-compose -f docker/docker-compose.yml exec -T db pg_dump -U cat_ai cat_ai > $BACKUP_DIR/cat_ai_backup_$DATE.sql

echo "📁 Creating media files backup..."
docker-compose -f docker/docker-compose.yml exec -T backend tar -czf - /app/media > $BACKUP_DIR/media_backup_$DATE.tar.gz

echo "✅ Backup complete: $BACKUP_DIR/"
ls -la $BACKUP_DIR/
