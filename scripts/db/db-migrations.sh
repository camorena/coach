#!/bin/bash
# db-migrations.sh
# Applies database migrations to Supabase

set -e # Exit on error

echo "🗃️ Applying database migrations..."

# Check if SUPABASE_URL and SUPABASE_SERVICE_KEY are set
if [ -z "$SUPABASE_URL" ] || [ -z "$SUPABASE_SERVICE_KEY" ]; then
    echo "❌ SUPABASE_URL and SUPABASE_SERVICE_KEY must be set"
    exit 1
fi

# Apply migrations
for migration in scripts/db/migrations/*.sql
do
    echo "📝 Applying migration: $(basename "$migration")"
    curl -X POST "$SUPABASE_URL/rest/v1/rpc/pgexecute" \
        -H "apikey: $SUPABASE_SERVICE_KEY" \
        -H "Authorization: Bearer $SUPABASE_SERVICE_KEY" \
        -H "Content-Type: application/json" \
        -d "{\"query\": \"$(cat "$migration")\"}"
    
    if [ $? -eq 0 ]; then
        echo "✅ Migration applied successfully"
    else
        echo "❌ Migration failed"
        exit 1
    fi
done

echo "✅ All migrations applied successfully!"
