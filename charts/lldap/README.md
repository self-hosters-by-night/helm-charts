# LLDAP

[LLDAP](https://github.com/lldap/lldap) is a lightweight authentication server that provides an opinionated, simplified LDAP interface for authentication. It integrates with many backends, from Keycloak to Authelia to Nextcloud and more!

## Requirements

- Kubernetes version >= 1.19

## Install

```shell
helm repo add self-hosters-by-night https://self-hosters-by-night.github.io/helm-charts
helm repo update self-hosters-by-night
helm install lldap self-hosters-by-night/lldap
```

## Notes

- The chart does not create the application Secret. It reads `secrets.existingSecret` when set, otherwise `<release fullname>-secret`; that Secret must contain `LLDAP_JWT_SECRET`, `LLDAP_KEY_SEED`, `LLDAP_LDAP_USER_PASS` (and `LLDAP_SMTP_OPTIONS__PASSWORD` when SMTP password reset is enabled). Enabling `externalSecrets.enabled` renders a `SecretStore` and an `ExternalSecret` (through the boilerplate library) that sync the KV path `externalSecrets.kvPath` into `<release fullname>-secret`. The SecretStore name and server (`externalSecrets.secretStore.name` and `externalSecrets.secretStore.server`) are required when the integration is enabled.

- Enable PostgreSQL with `postgres.enabled=true`. This deploys a CloudNativePG `Cluster` (`postgresql.cnpg.io/v1`) and injects its generated `<cluster>-app` `uri` as `LLDAP_DATABASE_URL`. The CloudNativePG operator must be installed in the cluster.
- To use an existing PostgreSQL database instead, leave `postgres.enabled=false` and set `postgres.external.url` (or point `postgres.external.existingSecret` at a Secret whose key contains the URL). The legacy `config.database.url` value is still supported for simple URLs.

## Migrating from the bundled postgres chart

Earlier chart versions bundled the `postgres` subchart. To move that data into a
CloudNativePG Cluster:

1. Keep the old release running and note the old database credentials.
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
   helm upgrade lldap self-hosters-by-night/lldap -n <namespace> -f values.yaml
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

## Upgrading

A major chart version change can indicate that there is an incompatible breaking change needing manual actions.

_No recent breaking changes needing manual actions._
