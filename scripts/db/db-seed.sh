#!/bin/bash
# db-seed.sh
# Seeds the database with initial data

set -e # Exit on error

echo "🌱 Seeding database..."

# Check if SUPABASE_URL and SUPABASE_SERVICE_KEY are set
if [ -z "$SUPABASE_URL" ] || [ -z "$SUPABASE_SERVICE_KEY" ]; then
    echo "❌ SUPABASE_URL and SUPABASE_SERVICE_KEY must be set"
    exit 1
fi

# Insert default plans
echo "📝 Creating default plans..."
curl -X POST "$SUPABASE_URL/rest/v1/plans" \
    -H "apikey: $SUPABASE_SERVICE_KEY" \
    -H "Authorization: Bearer $SUPABASE_SERVICE_KEY" \
    -H "Content-Type: application/json" \
    -d '[
  {
    "name": "Basic",
    "description": "Essential coaching features for individuals",
    "price": 49.99,
    "currency": "USD",
    "interval": "month",
    "interval_count": 1,
    "stripe_price_id": "price_basic_monthly",
    "features": ["1 session per month", "Chat support", "Resource library"],
    "is_active": true
  },
  {
    "name": "Professional",
    "description": "Advanced coaching for growing professionals",
    "price": 149.99,
    "currency": "USD",
    "interval": "month",
    "interval_count": 1,
    "stripe_price_id": "price_professional_monthly",
    "features": ["4 sessions per month", "Priority scheduling", "AI insights", "Video recordings"],
    "is_active": true
  },
  {
    "name": "Enterprise",
    "description": "Premium coaching for leadership teams",
    "price": 499.99,
    "currency": "USD",
    "interval": "month",
    "interval_count": 1,
    "stripe_price_id": "price_enterprise_monthly",
    "features": ["10 sessions per month", "Dedicated coach", "Team analytics", "Custom resources", "24/7 support"],
    "is_active": true
  }
]'

if [ $? -eq 0 ]; then
    echo "✅ Plans created successfully"
else
    echo "❌ Failed to create plans"
    exit 1
fi

echo "✅ Database seeding completed successfully!"
