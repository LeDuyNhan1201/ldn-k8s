# Helm Common Values Conventions Reference

> Purpose: Reference file describing common `values.yaml` conventions widely used across production Helm charts.
>
> These are NOT official Helm language keywords.
> They are ecosystem conventions adopted by charts from organizations such as:
>
> * Bitnami
> * Prometheus Community
> * Grafana
> * Elastic
> * ingress-nginx
> * Envoy Gateway
> * ArgoCD
>
> Understanding these conventions is important for:
>
> * Helm Umbrella Charts
> * GitOps
> * Multi-environment deployments
> * AI-agent generated configs
> * Production Kubernetes operations

---

# 1. Global Conventions

## global

Shared cross-chart values accessible by all subcharts.

```yaml
global:
  storageClass: longhorn
```

Typical usages:

* storageClass
* domain
* imageRegistry
* imagePullSecrets
* tls issuer
* environment name

---

# 2. Image Conventions

## image

Container image configuration.

```yaml
image:
  registry: docker.io
  repository: bitnami/keycloak
  tag: 25.0.0
  pullPolicy: IfNotPresent
```

Common fields:

| Field       | Purpose                  |
| ----------- | ------------------------ |
| registry    | Docker registry          |
| repository  | Image repository         |
| tag         | Image version            |
| digest      | Immutable image digest   |
| pullPolicy  | Pull behavior            |
| pullSecrets | Private registry secrets |

---

## imagePullSecrets

```yaml
imagePullSecrets:
  - my-registry-secret
```

Used for:

* private registries
* enterprise registries
* air-gapped clusters

---

# 3. Replica & Scaling Conventions

## replicaCount

Static replica count.

```yaml
replicaCount: 2
```

Mostly used for:

* Deployments
* StatefulSets

---

## autoscaling

Horizontal Pod Autoscaler configuration.

```yaml
autoscaling:
  enabled: true
  minReplicas: 2
  maxReplicas: 5
  targetCPUUtilizationPercentage: 80
```

Common fields:

| Field                             | Purpose          |
| --------------------------------- | ---------------- |
| enabled                           | Enable HPA       |
| minReplicas                       | Minimum replicas |
| maxReplicas                       | Maximum replicas |
| targetCPUUtilizationPercentage    | CPU threshold    |
| targetMemoryUtilizationPercentage | Memory threshold |

---

# 4. Resource Management Conventions

## resources

Pod resource requests and limits.

```yaml
resources:
  requests:
    cpu: 250m
    memory: 512Mi

  limits:
    cpu: 1
    memory: 1Gi
```

Widely used in almost all charts.

---

# 5. Scheduling Conventions

## nodeSelector

Pin workloads to nodes.

```yaml
nodeSelector:
  workload: identity
```

---

## tolerations

Allow scheduling onto tainted nodes.

```yaml
tolerations:
  - key: dedicated
    operator: Equal
    value: identity
    effect: NoSchedule
```

---

## affinity

Advanced scheduling rules.

```yaml
affinity: {}
```

Used for:

* zone spreading
* node isolation
* HA placement

---

## topologySpreadConstraints

Balanced pod spreading.

```yaml
topologySpreadConstraints: []
```

Common in HA systems.

---

## priorityClassName

Assign pod scheduling priority.

```yaml
priorityClassName: high-priority
```

---

# 6. Persistence Conventions

## persistence

Persistent volume settings.

```yaml
persistence:
  enabled: true
  storageClass: longhorn
  accessModes:
    - ReadWriteOnce
  size: 20Gi
```

Common fields:

| Field         | Purpose         |
| ------------- | --------------- |
| enabled       | Enable PVC      |
| storageClass  | Storage backend |
| accessModes   | PVC access mode |
| size          | PVC size        |
| existingClaim | Existing PVC    |

---

## volumePermissions

Init container for filesystem permissions.

```yaml
volumePermissions:
  enabled: true
```

Common in Bitnami charts.

---

## extraVolumes

Attach additional volumes.

```yaml
extraVolumes: []
```

---

## extraVolumeMounts

Attach extra volume mounts.

```yaml
extraVolumeMounts: []
```

Used heavily for:

* themes
* certs
* realm imports
* startup scripts

---

# 7. Networking Conventions

## service

Kubernetes Service configuration.

```yaml
service:
  type: ClusterIP
  port: 8080
```

Common fields:

| Field       | Purpose              |
| ----------- | -------------------- |
| type        | Service type         |
| port        | Service port         |
| targetPort  | Container port       |
| annotations | Cloud LB annotations |

---

## ingress

Ingress resource configuration.

```yaml
ingress:
  enabled: true
  className: nginx
```

Common fields:

| Field       | Purpose                    |
| ----------- | -------------------------- |
| enabled     | Enable ingress             |
| className   | Ingress controller         |
| hostname    | Primary domain             |
| tls         | TLS configuration          |
| annotations | Controller-specific config |

---

## networkPolicy

Kubernetes NetworkPolicy configuration.

```yaml
networkPolicy:
  enabled: true
```

Often supported by Bitnami charts.

---

# 8. Security Conventions

## tls

TLS configuration.

```yaml
tls:
  enabled: true
```

Typical usages:

* ingress TLS
* internal TLS
* database TLS

---

## auth

Authentication configuration.

```yaml
auth:
  username: admin
  password: secret
```

Often used in:

* databases
* Keycloak
* Redis
* RabbitMQ

---

## existingSecret

Reference existing Kubernetes Secret.

```yaml
existingSecret: keycloak-secret
```

Critical for:

* GitOps
* External Secrets
* Vault
* Sealed Secrets

---

## serviceAccount

ServiceAccount configuration.

```yaml
serviceAccount:
  create: true
  name: ""
```

---

## rbac

RBAC configuration.

```yaml
rbac:
  create: true
```

---

## podSecurityContext

Pod-level security settings.

```yaml
podSecurityContext:
  fsGroup: 1001
```

---

## containerSecurityContext

Container-level security settings.

```yaml
containerSecurityContext:
  runAsNonRoot: true
```

---

# 9. Monitoring Conventions

## metrics

Enable metrics exporter.

```yaml
metrics:
  enabled: true
```

Common fields:

| Field          | Purpose                         |
| -------------- | ------------------------------- |
| enabled        | Enable exporter                 |
| serviceMonitor | Prometheus Operator integration |
| podMonitor     | PodMonitor integration          |
| prometheusRule | Alert rules                     |

---

## serviceMonitor

Prometheus Operator ServiceMonitor.

```yaml
serviceMonitor:
  enabled: true
```

---

## podMonitor

Prometheus Operator PodMonitor.

```yaml
podMonitor:
  enabled: true
```

---

# 10. Environment Injection Conventions

## env

Environment variables.

```yaml
env:
  - name: KC_PROXY
    value: edge
```

---

## extraEnvVars

Extra environment variables.

```yaml
extraEnvVars: []
```

Bitnami convention.

---

## extraEnvVarsCM

Import env vars from ConfigMap.

```yaml
extraEnvVarsCM: my-config
```

---

## extraEnvVarsSecret

Import env vars from Secret.

```yaml
extraEnvVarsSecret: my-secret
```

---

# 11. Probe Conventions

## livenessProbe

Container liveness probe.

```yaml
livenessProbe:
  enabled: true
```

---

## readinessProbe

Readiness probe.

```yaml
readinessProbe:
  enabled: true
```

---

## startupProbe

Startup probe.

```yaml
startupProbe:
  enabled: true
```

Important for:

* slow JVM apps
* databases
* Keycloak

---

# 12. Update Strategy Conventions

## updateStrategy

Rolling update strategy.

```yaml
updateStrategy:
  type: RollingUpdate
```

---

## podDisruptionBudget

PDB configuration.

```yaml
podDisruptionBudget:
  enabled: true
  minAvailable: 1
```

Critical for HA systems.

---

# 13. Init & Lifecycle Conventions

## initContainers

Additional init containers.

```yaml
initContainers: []
```

---

## lifecycleHooks

Container lifecycle hooks.

```yaml
lifecycleHooks: {}
```

---

## command

Override container command.

```yaml
command: []
```

---

## args

Override container arguments.

```yaml
args: []
```

---

# 14. Namespace & Naming Conventions

## fullnameOverride

Override generated fullname.

```yaml
fullnameOverride: keycloak
```

---

## nameOverride

Override chart name.

```yaml
nameOverride: kc
```

---

## namespaceOverride

Override namespace.

```yaml
namespaceOverride: identity
```

---

# 15. Common Bitnami-Specific Conventions

## architecture

Database topology mode.

```yaml
architecture: replication
```

Common values:

* standalone
* replication

---

## primary

Primary database node config.

```yaml
primary: {}
```

---

## readReplicas

Replica database config.

```yaml
readReplicas:
  replicaCount: 2
```

---

## externalDatabase

External DB connectivity.

```yaml
externalDatabase:
  host: postgres
```

Used heavily by Keycloak.

---

# 16. Common GitOps Conventions

## annotations

Extra metadata annotations.

```yaml
annotations: {}
```

Used for:

* ArgoCD
* cert-manager
* Prometheus
* cloud integrations

---

## labels

Extra metadata labels.

```yaml
labels: {}
```

---

# 17. Common Multi-Environment Conventions

## environment

Logical environment name.

```yaml
environment: dev
```

Often custom-defined.

---

## domain

Domain configuration.

```yaml
domain:
  base: local.dev
```

---

# 18. Most Important Production Conventions

These appear in most enterprise Helm charts:

| Convention          | Importance  |
| ------------------- | ----------- |
| image               | Critical    |
| resources           | Critical    |
| persistence         | Critical    |
| service             | Critical    |
| ingress             | Critical    |
| metrics             | Critical    |
| autoscaling         | Critical    |
| affinity            | Critical    |
| tolerations         | Critical    |
| nodeSelector        | Critical    |
| existingSecret      | Critical    |
| tls                 | Critical    |
| networkPolicy       | Critical    |
| podDisruptionBudget | Critical    |
| extraEnvVars        | Very Common |
| extraVolumes        | Very Common |
| updateStrategy      | Very Common |
| serviceAccount      | Very Common |

---

# 19. Important Reality About Helm

These are conventions only.

Helm itself DOES NOT define:

* replicaCount
* image
* ingress
* resources
* metrics
* persistence

Charts define them.

The ecosystem standardized them informally over time.

---

# 20. Recommended Strategy For Umbrella Charts

## Use global ONLY for:

* storageClass
* domain
* environment
* imageRegistry
* TLS issuer
* monitoring defaults

## Use service-specific values for:

* replicas
* DB tuning
* cache tuning
* JVM options
* resource sizing

## Use instance-specific values for:

* tenant domains
* storage overrides
* namespace overrides
* scaling overrides
* isolated secrets
