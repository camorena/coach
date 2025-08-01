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
