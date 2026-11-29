# Changelog

All notable changes to the `boilerplate` Helm chart are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.18.1] - 2026-11-29

### Added

- `boilerplate.storage.pvc` now supports `volumeMode`.

### Fixed

- `boilerplate.storage.pvc` referenced `.Release.namespace`, which the helper
  dict does not provide, so every call failed. The namespace is now optional and
  defaults to the release namespace.
- `boilerplate.labels`, `boilerplate.annotations`, and `boilerplate.securityContext`
  merged into the `global` maps in place, so values from one resource leaked into
  the next (and pod-level security contexts leaked into containers). The helpers
  now merge into a fresh map.
- `boilerplate.labels` and `boilerplate.annotations` emitted a leading blank line,
  which produced an extra blank line when combined with `nindent`.

## [0.18.0] - 2026-11-29

### Fixed

- `boilerplate.securityContext` rendered invalid YAML because the first key was
  concatenated onto the `securityContext:` line. The rendered block now starts
  on its own line.

## [0.17.0] - 2026-11-28

### Added

- `boilerplate.externalsecret.template` helper for rendering ExternalSecret resources.
- `boilerplate.secretstore.template` helper for rendering SecretStore resources.

Earlier releases are listed on the [releases page](https://github.com/self-hosters-by-night/helm-charts/releases?q=boilerplate-).
