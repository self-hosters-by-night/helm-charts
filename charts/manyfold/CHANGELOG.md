# Changelog

All notable changes to the `manyfold` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.1] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext` and the PersistentVolumeClaim through
  `boilerplate.storage.pvc`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [2.0.0] - 2026-11-28

### Breaking Changes

- Removed the bundled `postgres` subchart dependency. `postgres.enabled=true` now deploys a
  CloudNativePG `Cluster` (`postgresql.cnpg.io/v1`) instead of a StatefulSet, and
  `postgres.external.*` connects the app to an existing database. Users upgrading from the
  bundled chart must run the migration upgrade described in the README; the old
  `postgres.host`, `postgres.existingSecret`, `postgres.env` and `postgres.persistence`
  values no longer exist.

### Added

- CloudNativePG Cluster provisioning (`postgres.enabled`) that uses the
  operator-generated application Secret, with configurable instances, image, storage
  and monitoring.
- Support for an existing PostgreSQL database through `postgres.external.*`.
- Opt-in one-shot migration (`postgres.migration.enabled`) that dumps the old bundled
  database and restores it into the new CNPG Cluster.
- Opt-in External Secrets integration that renders a SecretStore and an ExternalSecret
  through the boilerplate library.
- `startupProbe` support.
- CI values for chart-testing.

### Changed

- Replaced the chart-managed secret and SecretStore templates with boilerplate-based
  ExternalSecret templates.
- The `externalSecrets.secretStore.name` and `.server` values are now required when the
  External Secrets integration is enabled.
- Hardened the default pod and container security contexts (`RuntimeDefault` seccomp profile,
  no privilege escalation, all capabilities dropped except the ones required by the s6 init).
- Updated the bundled `valkey` dependency to 0.2.0.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod; it now
  probes `/health` because `/` redirects in a loop for single-user auto-login.

### Fixed

- Render the database and Valkey environment variables through the boilerplate environment
  helper, so the Deployment stays valid when `env` is empty.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=manyfold-).
