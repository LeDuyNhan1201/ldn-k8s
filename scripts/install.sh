#!/usr/bin/env bash

set -e

helm dependency update ./platform/charts

helm upgrade \
  --install ldn-k8s-platform \
  ./platform/charts \
  -f environments/dev/values.yaml