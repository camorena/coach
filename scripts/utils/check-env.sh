#!/bin/bash
# check-env.sh
# Checks that all required environment variables are set

set -e # Exit on error

echo "🧪 Checking environment variables..."

# Required variables
REQUIRED_VARS=(
    "VITE_SUPABASE_URL"
    "VITE_SUPABASE_ANON_KEY"
    "VITE_STRIPE_PUBLISHABLE_KEY"
    "VITE_APP_URL"
    "VITE_API_URL"
)

# Check if .env file exists
if [ ! -f .env ]; then
    echo "⚠️ No .env file found. Creating from .env.example..."
    cp .env.example .env
    echo "⚠️ Please update the .env file with your actual values."
fi

# Check each required variable
MISSING=false
for VAR in "${REQUIRED_VARS[@]}"; do
    if ! grep -q "^$VAR=" .env; then
        echo "❌ Missing required environment variable: $VAR"
        MISSING=true
    fi
done

if [ "$MISSING" = true ]; then
    echo "❌ Some required environment variables are missing. Please update your .env file."
    exit 1
else
    echo "✅ All required environment variables are set."
fi
