# Changelog

All notable changes to the `keycloak` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.3.1] - 2026-11-28

### Added

- Support for custom container `command` and `args`; defaults to `start-dev`.
- `startupProbe` support.
- Initial delays and failure thresholds for the liveness and readiness probes.
- Excluded `ci/` from the packaged chart via `.helmignore`.

### Changed

- Hardened the default pod and container security contexts: non-root UID/GID 1000,
  `RuntimeDefault` seccomp profile, and all capabilities dropped.
- Changed the default service port from 80 to 8080.
- Added a restricted Pod Security security context to the test-connection hook Pod and made
  the probe discard the response body so it works as an unprivileged user.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=keycloak-).
