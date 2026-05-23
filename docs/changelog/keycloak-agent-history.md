## [2026-05-23 22:38:44 +07]

### Added
- platform/charts/files/keycloak/realms/README.md
- platform/charts/files/keycloak/themes/README.md
- platform/charts/files/keycloak/providers/README.md
- docs/changelog/keycloak-agent-history.md

### Updated
- platform/charts/overrides/keycloak/base.yaml
- platform/charts/overrides/keycloak/ha.yaml
- platform/charts/overrides/keycloak/import.yaml
- platform/charts/overrides/keycloak/metrics.yaml
- platform/charts/overrides/keycloak/tls.yaml
- platform/charts/overrides/keycloak/values.yaml
- platform/charts/instances/_shared/keycloak.common.yaml
- platform/charts/instances/identity-1/keycloak/values.yaml
- platform/charts/instances/identity-1/keycloak/secrets.yaml
- platform/charts/instances/identity-2/keycloak/values.yaml
- platform/charts/instances/identity-2/keycloak/secrets.yaml
- platform/charts/templates/keycloak/external-secret.yaml
- platform/charts/templates/keycloak/network-policy.yaml
- platform/charts/templates/keycloak/pod-monitor.yaml
- platform/charts/templates/_helpers.tpl

### Decisions
- Use Bitnami-native keys for Keycloak production mode, clustering, HPA, TLS and external DB secrets.
- Keep Keycloak service internal-only (`ClusterIP`) and disable chart ingress because Envoy Gateway owns north-south ingress.
- Keep Bitnami chart `networkPolicy.enabled=false` and define one umbrella-owned Keycloak NetworkPolicy template to avoid overlapping policy definitions.
- Use custom PodMonitor template instead of chart ServiceMonitor for consistent label control with kube-prometheus-stack release selectors.
- Use optional ConfigMap/Secret-backed asset mounts plus init-container copy for realms/themes/providers to support startup import and extension delivery.
- Add reusable helper templates for Keycloak naming/namespace/labels and custom template value resolution.

### TODO
- Provide GitOps automation to generate `<release>-keycloak-realms`, `<release>-keycloak-themes`, and `<release>-keycloak-providers` from `platform/charts/files/keycloak/*`.
- Replace `cache.stack: kubernetes` with a non-deprecated clustering approach once platform cache topology is finalized.
- Validate NetworkPolicy egress hardening (`allowAllEgress=false`) per environment before enforcing restrictive mode.
- Confirm External Secrets Operator CRD/version and secret backend paths in each target cluster.
