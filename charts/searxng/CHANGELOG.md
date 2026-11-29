# Changelog

All notable changes to the `searxng` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.4.2] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext` and the PersistentVolumeClaim through
  `boilerplate.storage.pvc`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [1.4.1] - 2026-11-28

### Changed

- Applied the pod and container security contexts to the deployment and the settings
  init container.
- Hardened the defaults with a `RuntimeDefault` seccomp profile, no privilege escalation,
  and all capabilities dropped except the ones required to fix volume ownership.
- Added a restricted Pod Security security context to the test-connection hook Pod and made
  the probe discard the response body so it works as an unprivileged user.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=searxng-).
