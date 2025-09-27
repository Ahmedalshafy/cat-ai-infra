#!/bin/bash

# SSL Certificate Setup Script
echo "🔐 Setting up SSL certificates..."

# Check if certbot is installed
if ! command -v certbot &> /dev/null; then
    echo "📦 Installing certbot..."
    sudo apt update
    sudo apt install -y certbot python3-certbot-nginx
fi

# Get domain from environment or prompt
DOMAIN=${DOMAIN:-$(read -p "Enter your domain: " domain && echo $domain)}

# Stop services temporarily
echo "⏸️ Stopping services for certificate generation..."
docker-compose -f docker/docker-compose.yml -f docker/docker-compose.prod.yml down

# Generate certificate
echo "🌐 Generating SSL certificate for $DOMAIN..."
sudo certbot certonly --standalone \
    --preferred-challenges http \
    --email ${EMAIL:-admin@$DOMAIN} \
    --agree-tos \
    --no-eff-email \
    -d $DOMAIN

# Copy certificates
echo "📁 Copying certificates..."
sudo mkdir -p nginx/ssl
sudo cp /etc/letsencrypt/live/$DOMAIN/fullchain.pem nginx/ssl/cert.pem
sudo cp /etc/letsencrypt/live/$DOMAIN/privkey.pem nginx/ssl/key.pem
sudo chmod 644 nginx/ssl/cert.pem
sudo chmod 600 nginx/ssl/key.pem

# Restart services
echo "🔄 Restarting services with SSL..."
docker-compose -f docker/docker-compose.yml -f docker/docker-compose.prod.yml up -d

echo "✅ SSL setup complete!"
