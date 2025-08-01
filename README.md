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
   ```bash
   pnpm install
   ```
3. Copy `.env.example` to `.env.local` and update the values
4. Start the development server:
   ```bash
   pnpm dev
   ```

### Using Docker

Start the complete development environment with Docker:

```bash
make docker-up
```

Stop the Docker containers:

```bash
make docker-down
```

## Project Structure

```
coaching724/
├── scripts/            # Setup and utility scripts
├── src/                # Application source code
├── public/             # Static assets
├── packages/           # Monorepo packages
├── .github/workflows/  # GitHub Actions CI/CD
└── ...                 # Configuration files
```

## Available Scripts

- `pnpm dev`: Start the development server
- `pnpm build`: Build for production
- `pnpm test`: Run tests
- `pnpm lint`: Run ESLint
- `pnpm storybook`: Start Storybook

## Learn More

[Project documentation](./docs/README.md)
