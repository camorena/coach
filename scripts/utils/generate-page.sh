#!/bin/bash
# generate-page.sh
# Generates a new React page with TypeScript

set -e # Exit on error

# Check if page name is provided
if [ -z "$1" ]; then
  echo "❌ Error: Page name is required"
  echo "Usage: ./scripts/utils/generate-page.sh PageName [path/to/directory]"
  exit 1
fi

PAGE_NAME="$1"
PAGE_DIR="${2:-src/pages}"

# Create page file
cat > "$PAGE_DIR/$PAGE_NAME.tsx" << PAGE
import React from 'react'
import { Helmet } from 'react-helmet-async'

const $PAGE_NAME: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>$PAGE_NAME | Coaching724</title>
      </Helmet>
      <div className="container mx-auto py-8">
        <h1 className="text-3xl font-bold mb-6">$PAGE_NAME</h1>
        {/* Page content goes here */}
      </div>
    </>
  )
}

export default $PAGE_NAME
PAGE

# Create page test file
cat > "$PAGE_DIR/$PAGE_NAME.test.tsx" << TEST
import { render, screen } from '@testing-library/react'
import { MemoryRouter } from 'react-router-dom'
import { HelmetProvider } from 'react-helmet-async'
import $PAGE_NAME from './$PAGE_NAME'

describe('$PAGE_NAME', () => {
  it('renders the page title', () => {
    render(
      <HelmetProvider>
        <MemoryRouter>
          <$PAGE_NAME />
        </MemoryRouter>
      </HelmetProvider>
    )
    expect(screen.getByText('$PAGE_NAME')).toBeInTheDocument()
  })
})
TEST

echo "✅ Page $PAGE_NAME created successfully at $PAGE_DIR/$PAGE_NAME.tsx"
