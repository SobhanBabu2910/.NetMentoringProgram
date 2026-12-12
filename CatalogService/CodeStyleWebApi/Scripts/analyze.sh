#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

: "${SONAR_TOKEN:?Set SONAR_TOKEN first}"

PROJECT_KEY="${1:-CodeStyleWebApi}"

dotnet sonarscanner begin \
    "/k:${PROJECT_KEY}" \
    "/d:sonar.host.url=http://localhost:9000" \
    "/d:sonar.token=${SONAR_TOKEN}" \
    "/d:sonar.qualitygate.wait=true"

dotnet build \
    CodeStyleWebApi/CodeStyleWebApi.csproj \
    --no-incremental

dotnet sonarscanner end \
    "/d:sonar.token=${SONAR_TOKEN}"

echo "SonarQube analysis completed."