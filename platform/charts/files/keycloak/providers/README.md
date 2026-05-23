# Provider Assets

Place SPI provider JARs (or related artifacts) in this folder.

Expected runtime behavior:
- Provider files are mounted via Secret named `<release>-keycloak-providers`.
- At startup, `sync-keycloak-assets` copies content into `/opt/bitnami/keycloak/providers`.

For large binaries or many providers, prefer building a custom Keycloak image.
