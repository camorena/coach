#!/bin/bash
# setup-folder-structure.sh
# Creates the optimal folder structure for the Coaching724 application
# This script is idempotent and can be run multiple times

set -e # Exit on error

echo "📂 Setting up Coaching724 folder structure..."

# Create the component directory structure
echo "🧩 Creating component directory structure..."
mkdir -p src/components/{common,layout,auth,client,coach,admin,dashboard,marketing,scheduling,video,payment,form,ai}

# Create placeholder README files for each component directory
cat > src/components/common/README.md << EOF
# Common Components

Reusable components used throughout the application:
- Button
- Card
- Modal
- Dropdown
- Avatar
- Badge
- Tooltip
- Alert
- Tabs
- etc.
EOF

cat > src/components/layout/README.md << EOF
# Layout Components

Components that define the overall layout of pages:
- MainLayout
- AuthLayout
- DashboardLayout
- SideNav
- Header
- Footer
- etc.
EOF

cat > src/components/auth/README.md << EOF
# Authentication Components

Components related to user authentication:
- LoginForm
- RegisterForm
- ForgotPasswordForm
- ResetPasswordForm
- OAuthButtons
- MagicLinkForm
- etc.
EOF

cat > src/components/client/README.md << EOF
# Client Components

Components specific to the client experience:
- ClientDashboard
- SessionHistory
- BookSession
- ClientProfile
- CoachDirectory
- etc.
EOF

cat > src/components/coach/README.md << EOF
# Coach Components

Components specific to the coach experience:
- CoachDashboard
- ClientList
- SessionNotes
- CoachProfile
- Availability
- etc.
EOF

cat > src/components/admin/README.md << EOF
# Admin Components

Components for the admin interface:
- AdminDashboard
- UserManagement
- SystemSettings
- Analytics
- etc.
EOF

cat > src/components/dashboard/README.md << EOF
# Dashboard Components

Shared dashboard components:
- StatCard
- Chart
- RecentActivity
- UpcomingSession
- etc.
EOF

cat > src/components/marketing/README.md << EOF
# Marketing Components

Components for the public marketing site:
- Hero
- FeatureGrid
- Testimonial
- Pricing
- FAQ
- etc.
EOF

cat > src/components/scheduling/README.md << EOF
# Scheduling Components

Components for booking and scheduling:
- Calendar
- TimeSlotPicker
- SessionTypeSelector
- AvailabilityEditor
- etc.
EOF

cat > src/components/video/README.md << EOF
# Video Components

Components for video conferencing:
- VideoRoom
- VideoControls
- ParticipantGrid
- ChatPanel
- etc.
EOF

cat > src/components/payment/README.md << EOF
# Payment Components

Components for payment processing:
- StripeCheckout
- PaymentMethod
- SubscriptionDetails
- InvoiceList
- etc.
EOF

cat > src/components/form/README.md << EOF
# Form Components

Reusable form components:
- TextField
- SelectField
- CheckboxField
- RadioField
- TextAreaField
- DatePicker
- etc.
EOF

cat > src/components/ai/README.md << EOF
# AI Components

Components for AI functionality:
- ChatInterface
- AIAssistant
- InsightCard
- RecommendationList
- etc.
EOF

# Create the pages directory structure
echo "📄 Creating pages directory structure..."
mkdir -p src/pages/{auth,client,coach,admin,public}

# Create placeholder README files for each page directory
cat > src/pages/auth/README.md << EOF
# Authentication Pages

Pages related to user authentication:
- Login
- Register
- ForgotPassword
- ResetPassword
- VerifyEmail
- etc.
EOF

cat > src/pages/client/README.md << EOF
# Client Pages

Pages for the client portal:
- Dashboard
- Sessions
- Coaches
- Profile
- Resources
- etc.
EOF

cat > src/pages/coach/README.md << EOF
# Coach Pages

Pages for the coach portal:
- Dashboard
- Clients
- Calendar
- Sessions
- Profile
- etc.
EOF

cat > src/pages/admin/README.md << EOF
# Admin Pages

Pages for the admin portal:
- Dashboard
- Users
- Coaches
- Settings
- Analytics
- etc.
EOF

cat > src/pages/public/README.md << EOF
# Public Pages

Pages for the public marketing site:
- Home
- Features
- Pricing
- About
- Contact
- Blog
- etc.
EOF

# Create hooks directory structure
echo "🪝 Creating hooks directory structure..."
mkdir -p src/hooks/{auth,api,form,ui,storage}

# Create placeholder README files for each hooks directory
cat > src/hooks/auth/README.md << EOF
# Authentication Hooks

Hooks for authentication functionality:
- useAuth
- useUser
- usePermissions
- etc.
EOF

cat > src/hooks/api/README.md << EOF
# API Hooks

Hooks for API interactions:
- useFetch
- useMutation
- useQuery
- etc.
EOF

cat > src/hooks/form/README.md << EOF
# Form Hooks

Hooks for form functionality:
- useForm
- useField
- useValidation
- etc.
EOF

cat > src/hooks/ui/README.md << EOF
# UI Hooks

Hooks for UI functionality:
- useModal
- useToast
- useMediaQuery
- useTheme
- etc.
EOF

cat > src/hooks/storage/README.md << EOF
# Storage Hooks

Hooks for storage functionality:
- useLocalStorage
- useSessionStorage
- useSupabaseStorage
- etc.
EOF

# Create context directory structure
echo "🔄 Creating context directory structure..."
mkdir -p src/context

cat > src/context/README.md << EOF
# Context

React Context providers for global state:
- AuthContext
- ThemeContext
- NotificationContext
- etc.
EOF

# Create services directory structure
echo "🔌 Creating services directory structure..."
mkdir -p src/services/{auth,api,storage,analytics,ai,payment,notification,video}

# Create placeholder README files for each service directory
cat > src/services/auth/README.md << EOF
# Authentication Services

Services for authentication functionality:
- authService
- userService
- permissionService
- etc.
EOF

cat > src/services/api/README.md << EOF
# API Services

Services for API interactions:
- apiClient
- errorHandler
- etc.
EOF

cat > src/services/storage/README.md << EOF
# Storage Services

Services for storage functionality:
- storageService
- fileService
- etc.
EOF

cat > src/services/analytics/README.md << EOF
# Analytics Services

Services for analytics functionality:
- analyticsService
- trackingService
- etc.
EOF

cat > src/services/ai/README.md << EOF
# AI Services

Services for AI functionality:
- aiService
- chatService
- insightService
- etc.
EOF

cat > src/services/payment/README.md << EOF
# Payment Services

Services for payment functionality:
- stripeService
- subscriptionService
- invoiceService
- etc.
EOF

cat > src/services/notification/README.md << EOF
# Notification Services

Services for notification functionality:
- notificationService
- emailService
- smsService
- etc.
EOF

cat > src/services/video/README.md << EOF
# Video Services

Services for video functionality:
- videoService
- roomService
- recordingService
- etc.
EOF

# Create utils directory structure
echo "🔧 Creating utils directory structure..."
mkdir -p src/utils/{formatting,validation,helpers,constants}

# Create placeholder README files for each utils directory
cat > src/utils/formatting/README.md << EOF
# Formatting Utilities

Utilities for formatting data:
- formatDate
- formatCurrency
- formatPhone
- etc.
EOF

cat > src/utils/validation/README.md << EOF
# Validation Utilities

Utilities for validating data:
- validateEmail
- validatePassword
- validatePhone
- etc.
EOF

cat > src/utils/helpers/README.md << EOF
# Helper Utilities

General helper utilities:
- debounce
- throttle
- deepClone
- etc.
EOF

cat > src/utils/constants/README.md << EOF
# Constants

Application constants:
- routes
- apiEndpoints
- errorCodes
- etc.
EOF

# Create types directory structure
echo "📝 Creating types directory structure..."
mkdir -p src/types

cat > src/types/README.md << EOF
# Types

TypeScript type definitions:
- User
- Coach
- Client
- Session
- etc.
EOF

# Create styles directory structure
echo "🎨 Creating styles directory structure..."
mkdir -p src/styles

# Create assets directory structure
echo "🖼️ Creating assets directory structure..."
mkdir -p src/assets/{images,icons,fonts}

# Create public directory structure
echo "📁 Creating public directory structure..."
mkdir -p public/{images,icons,fonts}

# Create favicon
if [ ! -f public/favicon.svg ]; then
    echo "🌐 Creating placeholder favicon..."
    cat > public/favicon.svg << EOF
<svg width="32" height="32" viewBox="0 0 32 32" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect width="32" height="32" rx="8" fill="#17A79D"/>
  <path d="M9 16.5C9 12.3579 12.3579 9 16.5 9C20.6421 9 24 12.3579 24 16.5C24 20.6421 20.6421 24 16.5 24C12.3579 24 9 20.6421 9 16.5Z" stroke="white" stroke-width="2"/>
  <path d="M18 14L14 18" stroke="white" stroke-width="2" stroke-linecap="round"/>
  <path d="M14 14L18 18" stroke="white" stroke-width="2" stroke-linecap="round"/>
</svg>
EOF
fi

# Create robots.txt
if [ ! -f public/robots.txt ]; then
    echo "🤖 Creating robots.txt..."
    cat > public/robots.txt << EOF
User-agent: *
Allow: /
Disallow: /admin/
Disallow: /api/
Disallow: /auth/
Sitemap: https://coaching724.com/sitemap.xml
EOF
fi

# Create scripts directory structure
echo "📜 Creating scripts directory structure..."
mkdir -p scripts/{setup,db,deploy,utils}

# Create db scripts directory
mkdir -p scripts/db/{migrations,seeds}

# Create placeholder README files for scripts directories
cat > scripts/setup/README.md << EOF
# Setup Scripts

Scripts for setting up the application:
- setup-monorepo.sh
- setup-folder-structure.sh
- setup-styling.sh
- etc.
EOF

cat > scripts/db/README.md << EOF
# Database Scripts

Scripts for database operations:
- db-migrations.sh
- db-seed.sh
- etc.
EOF

cat > scripts/deploy/README.md << EOF
# Deployment Scripts

Scripts for deploying the application:
- deploy-staging.sh
- deploy-production.sh
- etc.
EOF

cat > scripts/utils/README.md << EOF
# Utility Scripts

Utility scripts:
- generate-component.sh
- generate-page.sh
- etc.
EOF

# Create docs directory structure
echo "📚 Creating docs directory structure..."
mkdir -p docs/{architecture,development,deployment,api}

# Create placeholder README files for docs directories
cat > docs/architecture/README.md << EOF
# Architecture Documentation

Documentation for the application architecture:
- Overview
- Data Flow
- Security
- etc.
EOF

cat > docs/development/README.md << EOF
# Development Documentation

Documentation for development:
- Getting Started
- Coding Standards
- Testing
- etc.
EOF

cat > docs/deployment/README.md << EOF
# Deployment Documentation

Documentation for deployment:
- Production Setup
- CI/CD Pipeline
- Monitoring
- etc.
EOF

cat > docs/api/README.md << EOF
# API Documentation

Documentation for the API:
- Authentication
- Users
- Sessions
- etc.
EOF

# Create .github directory structure
echo "🔄 Creating GitHub workflow directory structure..."
mkdir -p .github/workflows

# Create placeholder GitHub workflow files
cat > .github/workflows/ci.yml << EOF
name: CI

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: 18.x
          
      - uses: pnpm/action-setup@v2
        with:
          version: 7
          run_install: false
          
      - name: Get pnpm store directory
        shell: bash
        run: |
          echo "STORE_PATH=\$(pnpm store path --silent)" >> \$GITHUB_ENV
          
      - uses: actions/cache@v3
        with:
          path: \${{ env.STORE_PATH }}
          key: \${{ runner.os }}-pnpm-store-\${{ hashFiles('**/pnpm-lock.yaml') }}
          restore-keys: |
            \${{ runner.os }}-pnpm-store-
            
      - name: Install dependencies
        run: pnpm install
        
      - name: Lint
        run: pnpm lint
        
      - name: Test
        run: pnpm test
        
      - name: Build
        run: pnpm build
EOF

# Create placeholder GitHub workflow for deployment
cat > .github/workflows/deploy.yml << EOF
name: Deploy

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: 18.x
          
      - uses: pnpm/action-setup@v2
        with:
          version: 7
          run_install: false
          
      - name: Get pnpm store directory
        shell: bash
        run: |
          echo "STORE_PATH=\$(pnpm store path --silent)" >> \$GITHUB_ENV
          
      - uses: actions/cache@v3
        with:
          path: \${{ env.STORE_PATH }}
          key: \${{ runner.os }}-pnpm-store-\${{ hashFiles('**/pnpm-lock.yaml') }}
          restore-keys: |
            \${{ runner.os }}-pnpm-store-
            
      - name: Install dependencies
        run: pnpm install
        
      - name: Build
        run: pnpm build
        
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: \${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: \${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: \${{ secrets.VERCEL_PROJECT_ID }}
          vercel-args: '--prod'
EOF

# Create base React component script
echo "⚛️ Creating component generator script..."
cat > scripts/utils/generate-component.sh << EOF
#!/bin/bash
# generate-component.sh
# Generates a new React component with TypeScript and optional Storybook story

set -e # Exit on error

# Check if component name is provided
if [ -z "\$1" ]; then
  echo "❌ Error: Component name is required"
  echo "Usage: ./scripts/utils/generate-component.sh ComponentName [path/to/directory]"
  exit 1
fi

COMPONENT_NAME="\$1"
COMPONENT_DIR="\${2:-src/components/common}"

# Create component directory
mkdir -p "\$COMPONENT_DIR/\$COMPONENT_NAME"

# Create component file
cat > "\$COMPONENT_DIR/\$COMPONENT_NAME/\$COMPONENT_NAME.tsx" << COMP
import React from 'react'

export interface \${COMPONENT_NAME}Props {
  children?: React.ReactNode
  className?: string
}

export const \$COMPONENT_NAME: React.FC<\${COMPONENT_NAME}Props> = ({ 
  children,
  className = '',
}) => {
  return (
    <div className={\`\${className}\`}>
      {children}
    </div>
  )
}

export default \$COMPONENT_NAME
COMP

# Create component test file
cat > "\$COMPONENT_DIR/\$COMPONENT_NAME/\$COMPONENT_NAME.test.tsx" << TEST
import { render, screen } from '@testing-library/react'
import { \$COMPONENT_NAME } from './\$COMPONENT_NAME'

describe('\$COMPONENT_NAME', () => {
  it('renders children correctly', () => {
    render(<\$COMPONENT_NAME>Test Content</\$COMPONENT_NAME>)
    expect(screen.getByText('Test Content')).toBeInTheDocument()
  })

  it('applies custom className', () => {
    const { container } = render(<\$COMPONENT_NAME className="custom-class">Content</\$COMPONENT_NAME>)
    expect(container.firstChild).toHaveClass('custom-class')
  })
})
TEST

# Create component story file
cat > "\$COMPONENT_DIR/\$COMPONENT_NAME/\$COMPONENT_NAME.stories.tsx" << STORY
import type { Meta, StoryObj } from '@storybook/react'
import { \$COMPONENT_NAME } from './\$COMPONENT_NAME'

const meta: Meta<typeof \$COMPONENT_NAME> = {
  title: 'Components/\$COMPONENT_NAME',
  component: \$COMPONENT_NAME,
  parameters: {
    layout: 'centered',
  },
  tags: ['autodocs'],
}

export default meta
type Story = StoryObj<typeof \$COMPONENT_NAME>

export const Default: Story = {
  args: {
    children: 'Default \$COMPONENT_NAME',
  },
}

export const CustomClass: Story = {
  args: {
    children: 'Custom Class \$COMPONENT_NAME',
    className: 'bg-primary text-white p-4 rounded',
  },
}
STORY

# Create index file for easy imports
cat > "\$COMPONENT_DIR/\$COMPONENT_NAME/index.ts" << INDEX
export * from './\$COMPONENT_NAME'
export { default } from './\$COMPONENT_NAME'
INDEX

echo "✅ Component \$COMPONENT_NAME created successfully in \$COMPONENT_DIR/\$COMPONENT_NAME"
EOF

chmod +x scripts/utils/generate-component.sh

# Create base React page script
echo "📄 Creating page generator script..."
cat > scripts/utils/generate-page.sh << EOF
#!/bin/bash
# generate-page.sh
# Generates a new React page with TypeScript

set -e # Exit on error

# Check if page name is provided
if [ -z "\$1" ]; then
  echo "❌ Error: Page name is required"
  echo "Usage: ./scripts/utils/generate-page.sh PageName [path/to/directory]"
  exit 1
fi

PAGE_NAME="\$1"
PAGE_DIR="\${2:-src/pages}"

# Create page file
cat > "\$PAGE_DIR/\$PAGE_NAME.tsx" << PAGE
import React from 'react'
import { Helmet } from 'react-helmet-async'

const \$PAGE_NAME: React.FC = () => {
  return (
    <>
      <Helmet>
        <title>\$PAGE_NAME | Coaching724</title>
      </Helmet>
      <div className="container mx-auto py-8">
        <h1 className="text-3xl font-bold mb-6">\$PAGE_NAME</h1>
        {/* Page content goes here */}
      </div>
    </>
  )
}

export default \$PAGE_NAME
PAGE

# Create page test file
cat > "\$PAGE_DIR/\$PAGE_NAME.test.tsx" << TEST
import { render, screen } from '@testing-library/react'
import { MemoryRouter } from 'react-router-dom'
import { HelmetProvider } from 'react-helmet-async'
import \$PAGE_NAME from './\$PAGE_NAME'

describe('\$PAGE_NAME', () => {
  it('renders the page title', () => {
    render(
      <HelmetProvider>
        <MemoryRouter>
          <\$PAGE_NAME />
        </MemoryRouter>
      </HelmetProvider>
    )
    expect(screen.getByText('\$PAGE_NAME')).toBeInTheDocument()
  })
})
TEST

echo "✅ Page \$PAGE_NAME created successfully at \$PAGE_DIR/\$PAGE_NAME.tsx"
EOF

chmod +x scripts/utils/generate-page.sh

# Update project status
if [ -f .project/STATUS.md ]; then
    # Update completed components
    sed -i '' '/### Completed Components:/a\\
- Folder structure setup complete' .project/STATUS.md 2>/dev/null || sed -i '/### Completed Components:/a\
- Folder structure setup complete' .project/STATUS.md
    
    # Update in progress
    sed -i '' 's/- Monorepo configuration/- Component organization/' .project/STATUS.md 2>/dev/null || sed -i 's/- Monorepo configuration/- Component organization/' .project/STATUS.md
fi

# Copy this script to the scripts directory if running from a different location
if [ ! -f scripts/setup/setup-folder-structure.sh ]; then
    cp "$0" scripts/setup/setup-folder-structure.sh 2>/dev/null || :
    chmod +x scripts/setup/setup-folder-structure.sh
fi

echo "✅ Folder structure setup complete!"
echo "🚀 Next steps:"
echo "  1. Run './scripts/setup/setup-styling.sh' to set up Tailwind CSS"
echo "  2. Run './scripts/setup/setup-tooling.sh' to set up development tools"
echo "  3. Run 'pnpm dev' to start the development server"

exit 0