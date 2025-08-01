#!/bin/bash
# deploy-staging.sh
# Deploys the application to staging using Vercel

set -e # Exit on error

echo "🚀 Deploying Coaching724 to staging..."

# Install Vercel CLI if not installed
if ! command -v vercel &> /dev/null; then
    echo "📦 Installing Vercel CLI..."
    npm install -g vercel
fi

# Deploy to Vercel
echo "🔄 Deploying to Vercel preview environment..."
vercel --token $VERCEL_TOKEN --confirm

echo "✅ Deployment completed successfully!"
