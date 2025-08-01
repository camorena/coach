#!/bin/bash
# deploy-production.sh
# Deploys the application to production using Docker

set -e # Exit on error

echo "🚀 Deploying Coaching724 to production..."

# Pull latest changes
git pull origin main

# Build and start containers
docker-compose -f docker-compose.prod.yml build
docker-compose -f docker-compose.prod.yml up -d

echo "✅ Deployment completed successfully!"
