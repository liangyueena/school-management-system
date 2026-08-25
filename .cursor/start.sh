#!/usr/bin/env bash
# Per-boot startup for the AshaDeep Cloud Agent environment:
#   1. Start PostgreSQL and ensure the dev database exists.
#   2. Run the Spring Boot backend API in the foreground (the dev "server").
#
# The Flutter frontend is a mobile app and has no long-running server; build it
# on demand with `flutter build apk` (or run on a device/emulator).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH="$JAVA_HOME/bin:$PATH"

# ---------------------------------------------------------------------------
# PostgreSQL
# ---------------------------------------------------------------------------
sudo service postgresql start || true

# Wait for the server to accept connections.
for _ in $(seq 1 30); do
  if sudo -u postgres psql -tAc 'SELECT 1' >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

# Ensure the dev role password and database exist (idempotent).
sudo -u postgres psql -c "ALTER USER postgres WITH PASSWORD 'postgres';" >/dev/null 2>&1 || true
sudo -u postgres psql -tAc "SELECT 1 FROM pg_database WHERE datname='ashadeep_school_db'" | grep -q 1 \
  || sudo -u postgres createdb ashadeep_school_db

# ---------------------------------------------------------------------------
# Backend API (foreground)
# ---------------------------------------------------------------------------
cd "$REPO_ROOT/backend/school-backend"
set -a
# shellcheck disable=SC1091
source .env.local
set +a

exec ./mvnw spring-boot:run
