#!/bin/bash
# generate-secrets.sh
# Generates secrets for deployment environments

set -e # Exit on error

echo "🔐 Generating deployment secrets..."

# Function to generate a random string
generate_random_string() {
    openssl rand -base64 32 | tr -dc 'a-zA-Z0-9' | head -c $1
}

# Create .env file for development if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file for development..."
    cp .env.example .env
    
    # Generate random values for development
    sed -i '' "s/your_supabase_url/https:\/\/.supabase.co/g" .env 2>/dev/null || sed -i "s/your_supabase_url/https:\/\/.supabase.co/g" .env
    sed -i '' "s/your_supabase_anon_key//g" .env 2>/dev/null || sed -i "s/your_supabase_anon_key//g" .env
    sed -i '' "s/your_stripe_publishable_key/pk_test_/g" .env 2>/dev/null || sed -i "s/your_stripe_publishable_key/pk_test_/g" .env
fi

# Create .env.production file if it doesn't exist
if [ ! -f .env.production ]; then
    echo "📝 Creating .env.production file..."
    cp .env.example .env.production
    
    # Generate random values for production
    sed -i '' "s/your_supabase_url/https:\/\/.supabase.co/g" .env.production 2>/dev/null || sed -i "s/your_supabase_url/https:\/\/.supabase.co/g" .env.production
    sed -i '' "s/your_supabase_anon_key//g" .env.production 2>/dev/null || sed -i "s/your_supabase_anon_key//g" .env.production
    sed -i '' "s/your_stripe_publishable_key/pk_live_/g" .env.production 2>/dev/null || sed -i "s/your_stripe_publishable_key/pk_live_/g" .env.production
    sed -i '' "s|http://localhost:5173|https://coaching724.com|g" .env.production 2>/dev/null || sed -i "s|http://localhost:5173|https://coaching724.com|g" .env.production
fi

echo "✅ Secret generation complete. Please update the generated files with your actual values."
