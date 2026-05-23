# Realm Assets

Place realm export JSON files in this directory.

Expected runtime behavior:
- Files are mounted through a ConfigMap named `<release>-keycloak-realms`.
- At startup, `sync-keycloak-assets` copies all files into `/opt/bitnami/keycloak/data/import`.
- Keycloak starts with `--import-realm` and imports matching `*.json` files.

Keep this directory empty in source control unless real tenant realm files are required.
