#!/bin/bash
# setup-monorepo.sh
# Sets up the Coaching724 monorepo structure with all required dependencies
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "🚀 Setting up Coaching724 monorepo..."

# Check if macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
  echo "⚠️  Warning: This script is optimized for macOS. Some commands may not work on other operating systems."
fi

# Create base directories if they don't exist
mkdir -p scripts/setup scripts/db src public .github/workflows

# Check if pnpm is installed
if ! command -v pnpm &> /dev/null; then
    echo "🔧 Installing pnpm..."
    npm install -g pnpm
else
    echo "✅ pnpm is already installed"
fi

# Initialize package.json if it doesn't exist
if [ ! -f package.json ]; then
    echo "📦 Initializing package.json..."
    cat > package.json << EOF
{
  "name": "coaching724",
  "version": "0.1.0",
  "private": true,
  "description": "Enterprise-grade AI coaching platform",
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "preview": "vite preview",
    "lint": "eslint src --ext ts,tsx",
    "test": "vitest run",
    "test:watch": "vitest",
    "storybook": "storybook dev -p 6006",
    "build-storybook": "storybook build"
  },
  "engines": {
    "node": ">=16.0.0",
    "pnpm": ">=7.0.0"
  }
}
EOF
else
    echo "✅ package.json already exists"
fi

# Create pnpm-workspace.yaml if it doesn't exist
if [ ! -f pnpm-workspace.yaml ]; then
    echo "📂 Creating pnpm workspace configuration..."
    cat > pnpm-workspace.yaml << EOF
packages:
  - 'packages/*'
EOF
    mkdir -p packages
else
    echo "✅ pnpm workspace already configured"
fi

# Create .npmrc for pnpm configuration
if [ ! -f .npmrc ]; then
    echo "⚙️ Creating .npmrc configuration..."
    cat > .npmrc << EOF
node-linker=hoisted
shamefully-hoist=true
strict-peer-dependencies=false
auto-install-peers=true
EOF
else
    echo "✅ .npmrc already exists"
fi

# Initialize git if not already done
if [ ! -d .git ]; then
    echo "🔄 Initializing git repository..."
    git init
    git branch -M main
else
    echo "✅ Git repository already initialized"
fi

# Create .gitignore if it doesn't exist
if [ ! -f .gitignore ]; then
    echo "🙈 Creating .gitignore..."
    cat > .gitignore << EOF
# Dependencies
node_modules
.pnp
.pnp.js

# Testing
coverage

# Production
build
dist

# Misc
.DS_Store
.env.local
.env.development.local
.env.test.local
.env.production.local

# Logs
npm-debug.log*
yarn-debug.log*
yarn-error.log*
pnpm-debug.log*

# Editor directories and files
.idea
.vscode/*
!.vscode/extensions.json
!.vscode/settings.json
*.suo
*.ntvs*
*.njsproj
*.sln
*.sw?

# Local env files
.env
.env.local
.env.development.local
.env.test.local
.env.production.local
EOF
else
    echo "✅ .gitignore already exists"
fi

# Create .env.example file
if [ ! -f .env.example ]; then
    echo "🔐 Creating .env.example..."
    cat > .env.example << EOF
# Supabase
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key

# Stripe
VITE_STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key

# App Config
VITE_APP_URL=http://localhost:5173
VITE_API_URL=http://localhost:5173/api
EOF
else
    echo "✅ .env.example already exists"
fi

# Install core dependencies
echo "📚 Installing core dependencies..."
pnpm add -D typescript vite @vitejs/plugin-react vite-tsconfig-paths
pnpm add react react-dom react-router-dom
pnpm add @types/react @types/react-dom @types/node -D

# Install tailwind and styling dependencies
echo "🎨 Installing Tailwind CSS and styling dependencies..."
pnpm add -D tailwindcss postcss autoprefixer
pnpm add @headlessui/react @radix-ui/react-icons @radix-ui/react-navigation-menu @radix-ui/react-dialog @radix-ui/react-dropdown-menu

# Install testing tools
echo "🧪 Installing testing dependencies..."
pnpm add -D vitest @testing-library/react @testing-library/jest-dom @testing-library/user-event jsdom

# Install storybook
echo "📚 Installing Storybook..."
pnpm add -D @storybook/react @storybook/addon-links @storybook/addon-essentials @storybook/addon-interactions

# Install ESLint and Prettier
echo "✨ Installing ESLint and Prettier..."
pnpm add -D eslint eslint-plugin-react eslint-plugin-react-hooks @typescript-eslint/eslint-plugin @typescript-eslint/parser prettier eslint-plugin-prettier eslint-config-prettier

# Create tsconfig.json if it doesn't exist
if [ ! -f tsconfig.json ]; then
    echo "📝 Creating TypeScript configuration..."
    cat > tsconfig.json << EOF
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true,
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  },
  "include": ["src"],
  "references": [{ "path": "./tsconfig.node.json" }]
}
EOF
else
    echo "✅ tsconfig.json already exists"
fi

# Create tsconfig.node.json if it doesn't exist
if [ ! -f tsconfig.node.json ]; then
    cat > tsconfig.node.json << EOF
{
  "compilerOptions": {
    "composite": true,
    "skipLibCheck": true,
    "module": "ESNext",
    "moduleResolution": "bundler",
    "allowSyntheticDefaultImports": true
  },
  "include": ["vite.config.ts"]
}
EOF
else
    echo "✅ tsconfig.node.json already exists"
fi

# Create vite.config.ts if it doesn't exist
if [ ! -f vite.config.ts ]; then
    echo "⚡ Creating Vite configuration..."
    cat > vite.config.ts << EOF
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import tsconfigPaths from 'vite-tsconfig-paths';
import path from 'path';

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react(), tsconfigPaths()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
  server: {
    port: 5173,
    open: true,
  },
  build: {
    outDir: 'dist',
    sourcemap: true,
    rollupOptions: {
      output: {
        manualChunks: {
          react: ['react', 'react-dom'],
          router: ['react-router-dom'],
        },
      },
    },
  },
  test: {
    globals: true,
    environment: 'jsdom',
    setupFiles: './src/test/setup.ts',
  },
});
EOF
else
    echo "✅ vite.config.ts already exists"
fi

# Create Docker-related files
if [ ! -f docker-compose.yml ]; then
    echo "🐳 Creating Docker configuration..."
    cat > docker-compose.yml << EOF
version: '3.8'

services:
  app:
    build:
      context: .
      dockerfile: Dockerfile
    ports:
      - "5173:5173"
    volumes:
      - .:/app
      - /app/node_modules
    environment:
      - NODE_ENV=development
    depends_on:
      - supabase
    networks:
      - coaching724-network

  supabase:
    image: supabase/supabase-local
    ports:
      - "54321:54321"
      - "54322:54322"
    volumes:
      - supabase-data:/var/lib/postgresql/data
    networks:
      - coaching724-network

networks:
  coaching724-network:
    driver: bridge

volumes:
  supabase-data:
EOF
else
    echo "✅ docker-compose.yml already exists"
fi

if [ ! -f Dockerfile ]; then
    cat > Dockerfile << EOF
FROM node:18-alpine

WORKDIR /app

# Install pnpm
RUN npm install -g pnpm

# Copy package.json and lockfile
COPY package.json pnpm-lock.yaml* ./

# Install dependencies
RUN pnpm install

# Copy the rest of the code
COPY . .

# Expose port
EXPOSE 5173

# Run the app
CMD ["pnpm", "dev", "--host"]
EOF
else
    echo "✅ Dockerfile already exists"
fi

# Create Makefile for common commands
if [ ! -f Makefile ]; then
    echo "🛠️  Creating Makefile..."
    cat > Makefile << EOF
.PHONY: dev build test lint docker-up docker-down

# Development
dev:
	pnpm dev

# Build for production
build:
	pnpm build

# Run tests
test:
	pnpm test

# Run linting
lint:
	pnpm lint

# Start Docker containers
docker-up:
	docker-compose up -d

# Stop Docker containers
docker-down:
	docker-compose down

# Setup initial project
setup:
	./scripts/setup/setup-monorepo.sh
	./scripts/setup/setup-folder-structure.sh
	./scripts/setup/setup-styling.sh
	./scripts/setup/setup-tooling.sh
EOF
else
    echo "✅ Makefile already exists"
fi

# Create basic README.md if it doesn't exist
if [ ! -f README.md ]; then
    echo "📝 Creating README.md..."
    cat > README.md << EOF
# Coaching724

Enterprise-grade AI coaching platform built with React, TypeScript, and Supabase.

## Getting Started

### Prerequisites

- Node.js 16+
- pnpm 7+
- Docker (optional, for local development with Supabase)

### Installation

1. Clone the repository
2. Install dependencies:
   \`\`\`bash
   pnpm install
   \`\`\`
3. Copy \`.env.example\` to \`.env.local\` and update the values
4. Start the development server:
   \`\`\`bash
   pnpm dev
   \`\`\`

### Using Docker

Start the complete development environment with Docker:
\`\`\`bash
make docker-up
\`\`\`

Stop the Docker containers:
\`\`\`bash
make docker-down
\`\`\`

## Project Structure

\`\`\`
coaching724/
├── scripts/            # Setup and utility scripts
├── src/                # Application source code
├── public/             # Static assets
├── packages/           # Monorepo packages
├── .github/workflows/  # GitHub Actions CI/CD
└── ...                 # Configuration files
\`\`\`

## Available Scripts

- \`pnpm dev\`: Start the development server
- \`pnpm build\`: Build for production
- \`pnpm test\`: Run tests
- \`pnpm lint\`: Run ESLint
- \`pnpm storybook\`: Start Storybook

## Learn More

[Project documentation](./docs/README.md)
EOF
else
    echo "✅ README.md already exists"
fi

# Create directory structure for docs
mkdir -p docs/architecture docs/development docs/deployment

# Create the base docs README
if [ ! -f docs/README.md ]; then
    echo "📚 Creating documentation structure..."
    cat > docs/README.md << EOF
# Coaching724 Documentation

## Architecture

- [System Overview](./architecture/overview.md)
- [Data Flow](./architecture/data-flow.md)
- [Security](./architecture/security.md)

## Development

- [Getting Started](./development/getting-started.md)
- [Coding Standards](./development/coding-standards.md)
- [Testing](./development/testing.md)

## Deployment

- [Production Setup](./deployment/production.md)
- [CI/CD Pipeline](./deployment/ci-cd.md)
- [Monitoring](./deployment/monitoring.md)
EOF
else
    echo "✅ Documentation structure already exists"
fi

# Copy architecture diagram to docs
mkdir -p docs/architecture/diagrams

# Create initial src structure
mkdir -p src/{components,hooks,pages,styles,utils,assets,context,services,types}

# Create basic index files for key directories
touch src/components/index.ts
touch src/hooks/index.ts
touch src/pages/index.tsx
touch src/utils/index.ts

# Create initial index.html
if [ ! -f index.html ]; then
    echo "🖥️  Creating index.html..."
    cat > index.html << EOF
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="description" content="Coaching724 - Enterprise AI Coaching Platform" />
    <title>Coaching724</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
EOF
else
    echo "✅ index.html already exists"
fi

# Create base main.tsx
if [ ! -f src/main.tsx ]; then
    echo "⚛️  Creating React entry point..."
    cat > src/main.tsx << EOF
import React from 'react'
import ReactDOM from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import App from './App'
import './styles/globals.css'

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <BrowserRouter>
      <App />
    </BrowserRouter>
  </React.StrictMode>,
)
EOF
else
    echo "✅ src/main.tsx already exists"
fi

# Create base App.tsx
if [ ! -f src/App.tsx ]; then
    echo "📱 Creating App component..."
    cat > src/App.tsx << EOF
import { Routes, Route } from 'react-router-dom'
import { Suspense, lazy } from 'react'

// Lazy-loaded pages
const Home = lazy(() => import('./pages/Home'))
const NotFound = lazy(() => import('./pages/NotFound'))

// Loading component
const Loading = () => <div className="flex items-center justify-center min-h-screen">Loading...</div>

function App() {
  return (
    <Suspense fallback={<Loading />}>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="*" element={<NotFound />} />
      </Routes>
    </Suspense>
  )
}

export default App
EOF
else
    echo "✅ src/App.tsx already exists"
fi

# Create placeholder pages
if [ ! -f src/pages/Home.tsx ]; then
    echo "🏠 Creating placeholder Home page..."
    mkdir -p src/pages
    cat > src/pages/Home.tsx << EOF
import React from 'react'

const Home = () => {
  return (
    <div className="min-h-screen flex flex-col items-center justify-center bg-gradient-to-br from-slate-900 to-indigo-900 text-white p-4">
      <div className="max-w-3xl mx-auto text-center">
        <h1 className="text-5xl font-bold mb-6">Welcome to Coaching724</h1>
        <p className="text-xl mb-8">The enterprise-grade AI coaching platform is being built.</p>
        <div className="inline-flex bg-white/10 backdrop-blur-sm px-6 py-3 rounded-lg text-white">
          Coming Soon
        </div>
      </div>
    </div>
  )
}

export default Home
EOF
else
    echo "✅ src/pages/Home.tsx already exists"
fi

if [ ! -f src/pages/NotFound.tsx ]; then
    echo "❓ Creating NotFound page..."
    cat > src/pages/NotFound.tsx << EOF
import React from 'react'
import { Link } from 'react-router-dom'

const NotFound = () => {
  return (
    <div className="min-h-screen flex flex-col items-center justify-center bg-gradient-to-br from-slate-900 to-indigo-900 text-white p-4">
      <div className="max-w-md mx-auto text-center">
        <h1 className="text-6xl font-bold mb-4">404</h1>
        <p className="text-xl mb-8">Page not found</p>
        <Link to="/" className="inline-flex bg-white/10 backdrop-blur-sm px-6 py-3 rounded-lg text-white hover:bg-white/20 transition-colors">
          Go Home
        </Link>
      </div>
    </div>
  )
}

export default NotFound
EOF
else
    echo "✅ src/pages/NotFound.tsx already exists"
fi

# Create empty test setup file
mkdir -p src/test
if [ ! -f src/test/setup.ts ]; then
    echo "🧪 Creating test setup..."
    cat > src/test/setup.ts << EOF
import '@testing-library/jest-dom'

// Mock global variables or setup test environment here
EOF
else
    echo "✅ src/test/setup.ts already exists"
fi

# Update project status
if [ -f .project/STATUS.md ]; then
    # Update the status file to reflect progress
    sed -i '' 's/- None yet/- Monorepo setup complete\n- Core dependencies installed\n- Project structure initialized/' .project/STATUS.md 2>/dev/null || sed -i 's/- None yet/- Monorepo setup complete\n- Core dependencies installed\n- Project structure initialized/' .project/STATUS.md
    
    # Update the in-progress section
    sed -i '' 's/- Initial repository setup/- Monorepo configuration/' .project/STATUS.md 2>/dev/null || sed -i 's/- Initial repository setup/- Monorepo configuration/' .project/STATUS.md
fi

# Create shell scripts directory if it doesn't exist
mkdir -p scripts/setup

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-monorepo.sh ]; then
    cp "$0" scripts/setup/setup-monorepo.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-monorepo.sh
fi

echo "✅ Monorepo setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-folder-structure.sh' to complete the folder structure"
echo "  2. Run './scripts/setup/setup-styling.sh' to set up Tailwind CSS"
echo "  3. Run 'pnpm dev' to start the development server"

exit 0