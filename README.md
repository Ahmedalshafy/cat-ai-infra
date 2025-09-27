# Cat AI Infrastructure

This repository contains all infrastructure and deployment configurations for the Cat AI application.

## Quick Start

1. Copy environment template:
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

2. Deploy to production:
   ```bash
   ./scripts/deploy.sh
   ```

3. Setup SSL certificates:
   ```bash
   ./scripts/setup-ssl.sh
   ```

## Repository Structure

- `docker/` - Docker Compose configurations
- `nginx/` - Nginx configuration and SSL certificates
- `scripts/` - Deployment and maintenance scripts
- `monitoring/` - Monitoring stack configuration
- `docs/` - Documentation

## Development

```bash
# Start development environment
docker-compose -f docker/docker-compose.yml -f docker/docker-compose.dev.yml up

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

## Production Deployment

```bash
# Deploy to production
./scripts/deploy.sh

# Backup database
./scripts/backup.sh

# View production logs
docker-compose -f docker/docker-compose.yml -f docker/docker-compose.prod.yml logs -f
```

## Monitoring

Access monitoring dashboards:
- Application: https://yourdomain.com
- Monitoring: https://yourdomain.com/monitoring (if enabled)

## Support

For deployment issues, check:
1. `docs/troubleshooting.md`
2. Application logs: `docker-compose logs`
3. System resources: `docker stats`
