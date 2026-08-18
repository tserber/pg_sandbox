#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

docker compose up -d

echo "Waiting for Postgres to be ready..."
until docker compose exec -T postgres pg_isready -U sandbox -d sandbox > /dev/null 2>&1; do
    sleep 1
done

echo ""
echo "pg_sandbox is up."
echo "Connect with:  psql postgresql://sandbox:sandbox@localhost:5432/sandbox"
echo "Or, without a local psql install:  docker compose exec postgres psql -U sandbox -d sandbox"
