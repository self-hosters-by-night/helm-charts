# Changelog

All notable changes to the `bento` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.10.0] - 2026-11-28

### Added

- CI values (`ci/ci-values.yaml`) for chart-testing.
- Writable `/tmp` emptyDir volume and mount.

### Changed

- Hardened the default pod and container security contexts: non-root UID/GID 10001,
  `RuntimeDefault` seccomp profile, all capabilities dropped, and a read-only root filesystem.
- Excluded `ci/` from the packaged chart via `.helmignore`.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=bento-).
