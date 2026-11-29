# Changelog

All notable changes to the `mosquitto` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.7.2] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [0.7.1] - 2026-11-28

### Changed

- Hardened the default pod security context to run as non-root UID/GID 1883 with a
  `RuntimeDefault` seccomp profile.
- Dropped all Linux capabilities from the container security context and disabled
  privilege escalation.
- Mount the rendered configuration directory at `/mosquitto/config` instead of a
  `subPath` file, and make `mosquitto.conf` world-readable so the unprivileged
  container can read it.
- Added a restricted Pod Security security context to the test-connection hook Pod.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Passed the chart root to the boilerplate environment helpers, as required by boilerplate 0.17.0.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=mosquitto-).
