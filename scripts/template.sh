#!/usr/bin/env bash

set -euo pipefail

CHART_PATH="./platform/charts"
ENV_PATH="./environments/dev/values.yaml"

OUTPUT_DIR="./.rendered"
OUTPUT_FILE="${OUTPUT_DIR}/ldn-auth-dev.yaml"

mkdir -p "${OUTPUT_DIR}"

echo "========================================"
echo " Rendering Helm Templates"
echo "========================================"

helm template ldn-auth \
  "${CHART_PATH}" \
  -f "${ENV_PATH}" \
  > "${OUTPUT_FILE}"

echo ""
echo "========================================"
echo " Render Complete"
echo "========================================"

echo "Output:"
echo "${OUTPUT_FILE}"