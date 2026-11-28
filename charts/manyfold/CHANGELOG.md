# Changelog

All notable changes to the `manyfold` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-11-28

### Added

- Opt-in External Secrets integration that renders a SecretStore and an ExternalSecret
  through the boilerplate library.
- `startupProbe` support.
- CI values for chart-testing.

### Changed

- Replaced the chart-managed secret and SecretStore templates with boilerplate-based
  ExternalSecret templates.
- Hardened the default pod and container security contexts (`RuntimeDefault` seccomp profile,
  no privilege escalation, all capabilities dropped except the ones required by the s6 init).
- Updated the bundled `valkey` dependency to 0.2.0.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod; it now
  probes `/health` because `/` redirects in a loop for single-user auto-login.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=manyfold-).
