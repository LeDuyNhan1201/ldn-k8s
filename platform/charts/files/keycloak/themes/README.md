# Theme Assets

Place custom Keycloak theme directories/files in this folder.

Expected runtime behavior:
- Files are mounted through a ConfigMap named `<release>-keycloak-themes`.
- At startup, `sync-keycloak-assets` copies the contents into `/opt/bitnami/keycloak/themes`.

For large themes, prefer a custom image instead of ConfigMap payloads.
