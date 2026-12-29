# Changelog

All notable changes to the `popeye` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.7.3] - 2026-12-29

### Added

- `cronJob.ttlSecondsAfterFinished` value (defaults to 86400) rendered into
  the CronJob's `jobTemplate.spec`, so completed Jobs are cleaned up.

## [0.7.2] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [0.7.1] - 2026-11-28

### Added

- Writable `/tmp` emptyDir volume and mount for the CronJob.

### Changed

- Applied `podSecurityContext` at the pod level and `securityContext` to the container.
- Only mount the configuration volume when `cronJob.configuration` is set.
- Hardened the default pod and container security contexts.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=popeye-).
