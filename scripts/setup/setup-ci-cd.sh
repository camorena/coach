#!/bin/bash
# setup-ci-cd.sh
# Sets up continuous integration and deployment for the Coaching724 application
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🚀 Setting up CI/CD for Coaching724..."

# Detect OS for sed compatibility
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS (BSD) sed
  SED_INPLACE="sed -i ''"
else
  # GNU sed
  SED_INPLACE="sed -i"
fi

# Function to safely edit files with sed
safe_sed() {
  local file=$1
  local pattern=$2
  local replacement=$3
  
  if [[ "$OSTYPE" == "darwin"* ]]; then
    sed -i '' "$pattern$replacement" "$file" 2>/dev/null || echo "⚠️ Warning: Could not modify $file"
  else
    sed -i "$pattern$replacement" "$file" 2>/dev/null || echo "⚠️ Warning: Could not modify $file"
  fi
}

# Create GitHub Actions directory if it doesn't exist
mkdir -p .github/workflows

# [... rest of the script remains the same ...]

# Update package.json to include CI/CD related scripts
if [ -f package.json ]; then
    echo "📝 Updating package.json with CI/CD scripts..."
    
    # Check if the scripts already exist
    if ! grep -q "\"ci\":" package.json; then
        # Add the CI/CD scripts using the safe_sed function
        safe_sed "package.json" '/\"scripts\": {/' 'a\\
    \"ci\": \"pnpm lint && pnpm test && pnpm build\",\\
    \"preview\": \"vite preview\",\\
    \"deploy:staging\": \"./scripts/deploy/deploy-staging.sh\",\\
    \"deploy:production\": \"./scripts/deploy/deploy-production.sh\",\\
    \"check:env\": \"./scripts/utils/check-env.sh\",\\
    \"test:actions\": \"./scripts/utils/test-github-actions.sh\",'
    else
        echo "✅ CI/CD scripts already exist in package.json"
    fi
else
    echo "❌ package.json not found"
fi

# Update project status (using safe_sed)
if [ -f .project/STATUS.md ]; then
    echo "📝 Updating project status..."
    
    # Update completed components
    safe_sed ".project/STATUS.md" '/### Completed Components:/' 'a\\
- CI/CD pipeline setup complete\\
- GitHub Actions workflows for CI/CD\\
- Deployment scripts and configurations'
    
    # Update in progress
    safe_sed ".project/STATUS.md" 's/- CI\/CD pipeline/- Authentication system/' 
    
    # Update next up
    safe_sed ".project/STATUS.md" 's/- Core authentication system/- Public site pages\\
- Client portal implementation/' 
fi

# Check if vite.config.ts exists before attempting to modify it
if [ -f vite.config.ts ]; then
    echo "📝 Updating vite.config.ts to include bundle analyzer..."
    
    # First check if bundle analyzer is already included
    if ! grep -q "rollup-plugin-visualizer" vite.config.ts; then
        # Import section - add the import statement
        safe_sed "vite.config.ts" '/import/a\\
import { visualizer } from \"rollup-plugin-visualizer\";'
        
        # Add to plugins array
        safe_sed "vite.config.ts" '/plugins: \[/a\\
      visualizer({ open: true, gzipSize: true, brotliSize: true }),'
    else
        echo "✅ Bundle analyzer already configured in vite.config.ts"
    fi
else
    echo "⚠️ vite.config.ts not found, skipping bundle analyzer setup"
fi

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-ci-cd.sh ]; then
    mkdir -p scripts/setup
    cp "$0" scripts/setup/setup-ci-cd.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-ci-cd.sh
fi

echo "✅ CI/CD setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-auth.sh' to set up authentication"
echo "  2. Run './scripts/setup/setup-public-site.sh' to set up the public site"
echo "  3. Run './scripts/deploy/generate-secrets.sh' to generate deployment secrets"

exit 0