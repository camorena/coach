#!/bin/bash
# test-github-actions.sh
# Tests GitHub Actions workflows locally using act

set -e # Exit on error

echo "🧪 Testing GitHub Actions workflows locally..."

# Check if act is installed
if ! command -v act &> /dev/null; then
    echo "❌ act is not installed. Please install it to test GitHub Actions locally."
    echo "   Installation instructions: https://github.com/nektos/act#installation"
    exit 1
fi

# Run all workflows
act -j lint,test,build

echo "✅ GitHub Actions workflows tested successfully!"
