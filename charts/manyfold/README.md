# Manyfold

[Manyfold](https://manyfold.app) is a self-hosted digital asset manager for 3d print files.

## Install

```shell
helm repo add self-hosters-by-night https://self-hosters-by-night.github.io/helm-charts
helm repo update self-hosters-by-night
helm install manyfold self-hosters-by-night/manyfold
```

## Notes

- The default image (`manyfold3d/manyfold-solo`) bundles Redis inside the container; SQLite is stored under `/config`.
- Set `image.repository=ghcr.io/manyfold3d/manyfold` for the standard image (Rails + Sidekiq workers via s6). It requires an external Redis/Valkey — enable the bundled one with `valkey.enabled=true`, which configures `REDIS_URL` automatically.
- Enable PostgreSQL with `postgres.enabled=true`. This deploys a CloudNativePG `Cluster` (`postgresql.cnpg.io/v1`) and configures `DATABASE_*` from its generated `<cluster>-app` Secret. The CloudNativePG operator must be installed in the cluster.
- To use an existing PostgreSQL database instead, leave `postgres.enabled=false` and set `postgres.external.host` (plus `postgres.external.password` or `postgres.external.existingSecret`); otherwise Manyfold uses SQLite on the `/config` claim.
- The PostgreSQL adapter is only present in the full `ghcr.io/manyfold3d/manyfold` image, not in `manyfold-solo`; set `image.repository` accordingly when enabling PostgreSQL.

## Migrating from the bundled postgres chart

Earlier chart versions bundled the `postgres` subchart. To move that data into a
CloudNativePG Cluster:

1. Keep the old release running and note the old database credentials (the
   `postgres.env.vars.POSTGRES_PASSWORD` value or the Secret it referenced).
2. Upgrade once with both the new database and the migration enabled:

   ```yaml
   postgres:
     enabled: true
     cnpg:
       storage:
         storageClass: <storage-class>
     migration:
       enabled: true
       storage:
         storageClass: <storage-class>   # PVC that holds the dump
       source:
         password: <old-password>        # or source.existingSecret
   ```

   ```shell
   helm upgrade manyfold self-hosters-by-night/manyfold -n <namespace> -f values.yaml
   ```

   A pre-upgrade hook dumps the old database to a PVC, then a Job restores it into
   the new Cluster. The app waits for the restore to finish before starting.
3. Verify the data, then disable the migration (`postgres.migration.enabled=false`)
   and upgrade again. Remove the leftover dump resources:

   ```shell
   kubectl delete job <release>-postgres-dump -n <namespace>
   kubectl delete pvc <release>-postgres-migration -n <namespace>
   ```

The old StatefulSet is removed by the upgrade; its PVCs are retained by
Kubernetes and can be deleted after the migration is verified.
- `SECRET_KEY_BASE` is read from a Secret you provide (`env.fromSecret` defaults to the release Secret). Enabling `externalSecrets.enabled` renders a chart-managed `SecretStore`/`ExternalSecret` (through the boilerplate library) that syncs the KV path `externalSecrets.kvPath` into that Secret; `externalSecrets.secretStore.name` and `.server` are required when it is enabled. Otherwise create the Secret yourself or set `env.fromSecret: null` and use `env.vars`.
