# Changelog

All notable changes to the `chrome` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.7.2] - 2026-11-29

### Changed

- Render the pod and container security contexts through
  `boilerplate.securityContext`.
- Bumped the `boilerplate` dependency to 0.18.1.

## [0.7.1] - 2026-11-28

### Changed

- Added a `RuntimeDefault` seccomp profile to the pod security context and moved
  `runAsNonRoot`/`runAsUser` there from the container security context.
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod; it now
  probes Chrome's `/json/version` endpoint with a `localhost` Host header, which the DevTools
  server requires.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=chrome-).
