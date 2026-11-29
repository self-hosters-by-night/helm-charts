# Changelog

All notable changes to the `template` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.8.1] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext` and the PersistentVolumeClaim through
  `boilerplate.storage.pvc`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [0.8.0] - 2026-11-28

### Added

- Opt-in ExternalSecret rendering through the boilerplate library, including a
  chart-managed SecretStore. The SecretStore name and server are required when
  `secret.create` is true.

### Changed

- Replaced the chart-managed secret and SecretStore templates with boilerplate-based
  ExternalSecret templates.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=template-).
