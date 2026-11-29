# Changelog

All notable changes to the `postgres` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.14.6] - 2026-11-28

### Deprecated

- The chart is deprecated in favour of CloudNativePG. The `lldap` and `manyfold`
  charts now deploy a `postgresql.cnpg.io/v1` Cluster or connect to an existing
  database instead of using this chart as a subchart.

### Added

- CI values (`ci/ci-values.yaml`) for chart-testing.

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext`.
- Bumped the `boilerplate` dependency to 0.18.1.
- Added a `RuntimeDefault` seccomp profile to the pod security context.
- Kept the root bootstrap that the upstream image requires and dropped all Linux
  capabilities except the ones the entrypoint uses (`CHOWN`, `DAC_OVERRIDE`, `FOWNER`,
  `SETGID`, `SETUID`). Running as a non-root user fails `initdb` when `fsGroup` does not
  grant ownership of the data directory.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=postgres-).
