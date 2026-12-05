# Changelog

All notable changes to the `lldap` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.8.2] - 2026-12-05

### Changed

- Updated LLDAP to 0.6.4.

## [0.8.1] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext` and the PersistentVolumeClaim through
  `boilerplate.storage.pvc`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [0.8.0] - 2026-11-28

### Breaking Changes

- Removed the bundled `postgres` subchart dependency. `postgres.enabled=true` now deploys a
  CloudNativePG `Cluster` (`postgresql.cnpg.io/v1`) instead of a StatefulSet, and
  `postgres.external.*` connects LLDAP to an existing database. The old subchart values
  (`postgres.env`, `postgres.persistence`, `postgres.podSecurityContext`, ...) no longer
  exist. `config.database.url` remains supported for simple external URLs.
- Users upgrading from the bundled chart must run the migration upgrade described in the
  README.

### Added

- CloudNativePG Cluster provisioning (`postgres.enabled`) that uses the
  operator-generated application Secret, with configurable instances, image, storage
  and monitoring.
- Support for an existing PostgreSQL database through `postgres.external.url` or an
  existing Secret containing the URL.
- Opt-in one-shot migration (`postgres.migration.enabled`) that dumps the old bundled
  database and restores it into the new CNPG Cluster.
- Opt-in External Secrets integration (`externalSecrets.enabled`) that renders a SecretStore
  and an ExternalSecret through the boilerplate library.
- `secrets.existingSecret` support; the deployment now injects the `<fullname>-secret` Secret
  via `envFrom`.
- CI values for chart-testing.

### Changed

- Replaced the chart-managed secret and SecretStore templates with boilerplate-based
  ExternalSecret templates.
- The `externalSecrets.secretStore.name` and `.server` values are now required when the
  External Secrets integration is enabled.
- Removed the leftover `NEXTAUTH_SECRET` default; application secrets are read from the
  release Secret.
- Passed the chart root to the boilerplate environment helpers, as required by boilerplate 0.17.0.
- Dropped all Linux capabilities except the ones required by the upstream entrypoint
  (chown, gosu, and `KILL` so tini can forward signals to the dropped-privilege process).
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod and made
  the probe discard the response body so it works as an unprivileged user.

### Fixed

- Restored injection of the chart-managed ConfigMap (`<fullname>-config`, or
  `config.existingConfigMap`) into the container environment. It was dropped when the
  Deployment moved to the boilerplate environment helpers, leaving LLDAP without
  `LLDAP_LDAP_BASE_DN` and unable to start.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=lldap-).
