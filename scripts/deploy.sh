#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/opt/homelab/homelab-infrastructure"

echo "==> Deploy started at $(date)"
echo "==> Deploy directory: $APP_DIR"

cd "$APP_DIR"

echo "==> Pulling latest code"
git pull --ff-only

echo "==> Pulling container images"
docker compose pull

echo "==> Applying Docker Compose changes"
docker compose up -d --remove-orphans

echo "==> Deployment complete"
docker ps
