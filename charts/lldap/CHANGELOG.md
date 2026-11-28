# Changelog

All notable changes to the `lldap` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.7.0] - 2026-11-28

### Added

- Opt-in External Secrets integration (`externalSecrets.enabled`) that renders a SecretStore
  and an ExternalSecret through the boilerplate library.
- `secrets.existingSecret` support; the deployment now injects the `<fullname>-secret` Secret
  via `envFrom`.
- CI values for chart-testing.

### Changed

- Replaced the chart-managed secret and SecretStore templates with boilerplate-based
  ExternalSecret templates.
- Removed the leftover `NEXTAUTH_SECRET` default; application secrets are read from the
  release Secret.
- Passed the chart root to the boilerplate environment helpers, as required by boilerplate 0.17.0.
- Dropped all Linux capabilities except the ones required by the upstream entrypoint
  (chown, gosu, and `KILL` so tini can forward signals to the dropped-privilege process).
- Excluded `ci/` from the packaged chart via `.helmignore`.
- Pointed the `boilerplate` dependency at the published chart repository and updated it to 0.17.0.
- Added a restricted Pod Security security context to the test-connection hook Pod and made
  the probe discard the response body so it works as an unprivileged user.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=lldap-).
