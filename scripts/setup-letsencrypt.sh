#!/bin/bash

# Let's Encrypt SSL Certificate Setup for Cat AI
# This script sets up a proper SSL certificate using Let's Encrypt

echo "🔐 Setting up Let's Encrypt SSL Certificate for Cat AI..."

# Install certbot if not already installed
if ! command -v certbot &> /dev/null; then
    echo "📦 Installing certbot..."
    sudo apt update
    sudo apt install -y certbot python3-certbot-nginx
fi

# Stop nginx temporarily to allow certbot to bind to port 80
echo "⏸️  Temporarily stopping Cat AI services..."
docker-compose down

# Get the SSL certificate
echo "🌐 Obtaining SSL certificate from Let's Encrypt..."
sudo certbot certonly --standalone \
    --preferred-challenges http \
    --email your-email@example.com \
    --agree-tos \
    --no-eff-email \
    -d myservices.eastus.cloudapp.azure.com

# Copy certificates to our SSL directory
echo "📁 Copying certificates..."
sudo mkdir -p /tmp/ssl
sudo cp /etc/letsencrypt/live/myservices.eastus.cloudapp.azure.com/fullchain.pem /tmp/ssl/cert.pem
sudo cp /etc/letsencrypt/live/myservices.eastus.cloudapp.azure.com/privkey.pem /tmp/ssl/key.pem
sudo chmod 644 /tmp/ssl/cert.pem
sudo chmod 600 /tmp/ssl/key.pem

# Restart Cat AI with the new certificates
echo "🚀 Restarting Cat AI with Let's Encrypt certificates..."
docker-compose up -d

echo "✅ Let's Encrypt SSL certificate setup complete!"
echo ""
echo "🌍 Your application is now available with a valid SSL certificate at:"
echo "   https://myservices.eastus.cloudapp.azure.com/cat-ai/"
echo ""
echo "📋 Certificate auto-renewal:"
echo "   Certificates will expire in 90 days"
echo "   Set up a cron job to renew automatically:"
echo "   sudo crontab -e"
echo "   Add: 0 12 * * * /usr/bin/certbot renew --quiet && /path/to/cat_ai/renew-certs.sh"
echo ""
echo "⚠️  IMPORTANT: Update the email address in this script before running!"
