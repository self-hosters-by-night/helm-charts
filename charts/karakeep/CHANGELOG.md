# Changelog

All notable changes to the `karakeep` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.0.1] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext` and the PersistentVolumeClaim through
  `boilerplate.storage.pvc`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [3.0.0] - 2026-11-28

### Added

- ExternalSecret resources, rendered through the boilerplate library, for `NEXTAUTH_SECRET`
  and the Meilisearch master key.
- SecretStore configuration via `externalSecrets.secretStore`; the name and server are
  required when External Secrets is enabled.
- CI values and manifests for chart-testing.

### Changed

- **Breaking:** External Secrets integration is now opt-in (`externalSecrets.enabled: false`);
  it was previously always enabled.
- Replaced the chart-managed SecretStore and Meilisearch secret templates with
  boilerplate-based ExternalSecret templates.
- Removed the `NEXTAUTH_SECRET` placeholder from the default values.
- Passed the chart root to the boilerplate environment helpers, as required by boilerplate 0.17.0.
- Hardened the default pod and container security contexts.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod and made
  the probe discard the response body so it works as an unprivileged user.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=karakeep-).
