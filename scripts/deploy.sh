#!/bin/bash

# Cat AI Deployment Script
# This script builds and deploys the Cat AI application with subpath support

echo "🐱 Starting Cat AI Deployment..."

# Stop existing containers
echo "📦 Stopping existing containers..."
docker-compose down

# Build the application with subpath support
echo "🔨 Building frontend with subpath support..."
cd cat-ai_frontend
npm run build
cd ..

# Build and start all services
echo "🚀 Building and starting services..."
docker-compose build
docker-compose up -d

# Run migrations
echo "📊 Running database migrations..."
docker-compose exec backend python manage.py migrate

# Collect static files
echo "📁 Collecting static files..."
docker-compose exec backend python manage.py collectstatic --noinput

echo "✅ Deployment complete!"
echo ""
echo "🌍 Your application should now be available at:"
echo "   - Local: http://localhost/"
echo "   - Local (subpath): http://localhost/cat-ai/"
echo "   - Production: https://myservices.eastus.cloudapp.azure.com/cat-ai/"
echo ""
echo "📋 To check logs, run: docker-compose logs -f"
echo "🔧 To stop services, run: docker-compose down"
