#!/usr/bin/env bash
# Idempotent repository bootstrap for the AshaDeep School Management System
# Cloud Agent development environment. Safe to run repeatedly.
#
# Base image (provided by the environment snapshot) is expected to contain:
#   - PostgreSQL 16          (apt: postgresql)
#   - OpenJDK 17             (/usr/lib/jvm/java-17-openjdk-amd64)
#   - Flutter SDK 3.38.4     ($HOME/flutter, pinned to match the project)
#   - Android SDK cmdline    ($HOME/android-sdk: platform-tools, android-34/36, build-tools)
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export ANDROID_SDK_ROOT="$HOME/android-sdk"
export FLUTTER_GIT_URL="https://github.com/flutter/flutter.git"
export PATH="$JAVA_HOME/bin:$HOME/flutter/bin:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$PATH"

# Expose the toolchain in interactive shells (idempotent, guarded by marker).
MARKER="# >>> ashadeep dev env >>>"
if ! grep -qF "$MARKER" "$HOME/.bashrc" 2>/dev/null; then
  {
    echo "$MARKER"
    echo 'export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64'
    echo 'export ANDROID_SDK_ROOT="$HOME/android-sdk"'
    echo 'export FLUTTER_GIT_URL="https://github.com/flutter/flutter.git"'
    echo 'export PATH="$JAVA_HOME/bin:$HOME/flutter/bin:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$PATH"'
    echo "# <<< ashadeep dev env <<<"
  } >> "$HOME/.bashrc"
fi

# ---------------------------------------------------------------------------
# Backend (Spring Boot)
# ---------------------------------------------------------------------------
cd "$REPO_ROOT/backend/school-backend"
chmod +x mvnw

# Local, non-production dev secrets. Generated once and reused so field-level
# encryption keys stay stable across restarts. This file is gitignored.
if [ ! -f .env.local ]; then
  cat > .env.local <<EOF
# Auto-generated LOCAL DEV secrets for the Cloud Agent environment.
# NOT for production. This file is gitignored.
export DB_URL=jdbc:postgresql://localhost:5432/ashadeep_school_db
export DB_USERNAME=postgres
export DB_PASSWORD=postgres
export JWT_SECRET=$(openssl rand -base64 64 | tr -d '\n')
export DB_ENCRYPTION_KEY=$(openssl rand -base64 32 | tr -d '\n')
EOF
fi

# Resolve dependencies and compile (warms ~/.m2 and validates the build).
./mvnw -q -DskipTests package

# ---------------------------------------------------------------------------
# Frontend (Flutter)
# ---------------------------------------------------------------------------
cd "$REPO_ROOT/frontend"

# API endpoint used by the Flutter app in debug mode (gitignored).
[ -f .env ] || echo 'API_BASE_URL=http://localhost:8081/api' > .env

# Point the Android Gradle build at the Flutter and Android SDKs (gitignored).
touch android/local.properties
grep -q '^flutter.sdk=' android/local.properties || printf 'flutter.sdk=%s\n' "$HOME/flutter" >> android/local.properties
grep -q '^sdk.dir=' android/local.properties || printf 'sdk.dir=%s\n' "$ANDROID_SDK_ROOT" >> android/local.properties

flutter pub get

echo "install.sh: bootstrap complete"
