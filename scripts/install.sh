#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="ldn-auth"

NAMESPACE="platform-system"

CHART_PATH="./platform/charts"

ENV_PATH="./environments/dev/values.yaml"

echo "========================================"
echo " Installing Helm Release"
echo "========================================"

helm upgrade \
  --install "${RELEASE_NAME}" \
  "${CHART_PATH}" \
  --namespace "${NAMESPACE}" \
  --create-namespace \
  -f "${ENV_PATH}" \
  --wait \
  --timeout 15m

echo ""
echo "========================================"
echo " Install Complete"
echo "========================================"

echo "Release: ${RELEASE_NAME}"
echo "Namespace: ${NAMESPACE}"