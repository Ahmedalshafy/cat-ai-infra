#!/bin/bash

# SSL Certificate Renewal Script for Cat AI
# This script renews Let's Encrypt certificates and restarts the application

echo "🔄 Renewing SSL certificates for Cat AI..."

# Copy renewed certificates
sudo cp /etc/letsencrypt/live/myservices.eastus.cloudapp.azure.com/fullchain.pem /tmp/ssl/cert.pem
sudo cp /etc/letsencrypt/live/myservices.eastus.cloudapp.azure.com/privkey.pem /tmp/ssl/key.pem
sudo chmod 644 /tmp/ssl/cert.pem
sudo chmod 600 /tmp/ssl/key.pem

# Restart the frontend container to load new certificates
cd /home/azureuser/cat_ai
docker-compose restart frontend

echo "✅ SSL certificates renewed and Cat AI restarted!"
