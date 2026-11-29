# Changelog

All notable changes to the `valkey` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.1] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [0.2.0] - 2026-11-28

### Changed

- Hardened the default pod and container security contexts (`RuntimeDefault` seccomp profile,
  no privilege escalation).
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=valkey-).
