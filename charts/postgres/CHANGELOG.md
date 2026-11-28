# Changelog

All notable changes to the `postgres` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.14.6] - 2026-11-28

### Added

- CI values (`ci/ci-values.yaml`) for chart-testing.

### Changed

- Added a `RuntimeDefault` seccomp profile to the pod security context.
- Dropped all Linux capabilities from the container security context.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=postgres-).
