#!/usr/bin/env bash

set -euo pipefail

CHART_PATH="./platform/charts"
ENV_PATH="./environments/dev/values.yaml"

echo "========================================"
echo " Helm Dependency Build"
echo "========================================"

helm dependency build "${CHART_PATH}"

echo ""
echo "========================================"
echo " Helm Lint"
echo "========================================"

helm lint "${CHART_PATH}" \
  -f "${ENV_PATH}"

echo ""
echo "========================================"
echo " Helm Template Validation"
echo "========================================"

helm template ldn-auth \
  "${CHART_PATH}" \
  -f "${ENV_PATH}" \
  > /tmp/ldn-auth-rendered.yaml

echo ""
echo "========================================"
echo " YAML Validation Complete"
echo "========================================"

echo "Rendered manifests:"
echo "/tmp/ldn-auth-rendered.yaml"

echo ""
echo "Lint completed successfully."