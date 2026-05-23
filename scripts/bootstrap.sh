#!/usr/bin/env bash

set -euo pipefail

# Add Helm repositories and update dependencies
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm dependency update ./platform/charts