# helm-charts

[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/self-hosters-by-night)](https://artifacthub.io/packages/search?repo=self-hosters-by-night)

## Charts

## Library Charts

| Chart | Description |
| ----- | ----------- |
| [boilerplate](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/boilerplate) | Collection of templates to ease chart maintainability. Take a look at the [template](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/template) chart for examples on how to use them. |

## Application Charts

| Chart | Description |
| ----- | ----------- |
| [bento](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/bento) | A declarative data streaming service with chained processing steps. |
| [chrome](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/chrome) | Headless Chrome browser in Kubernetes, perfect for web scraping, automated testing, and browser automation tasks. |
| [karakeep](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/karakeep) | Self-hosted knowledge management and bookmark organizer with AI-powered features. |
| [keycloak](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/keycloak) | Open Source Identity and Access Management for modern applications and services. |
| [lldap](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/lldap) | Lightweight authentication server with a simplified LDAP interface. |
| [manyfold](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/manyfold) | Self-hosted digital asset manager for 3D print files. |
| [mosquitto](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/mosquitto) | Lightweight MQTT broker for IoT and other messaging workloads. |
| [popeye](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/popeye) | Utility that scans live Kubernetes clusters and reports potential issues with deployed resources and configurations. |
| [postgres](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/postgres) | Deprecated: use CloudNativePG instead. An object-relational database system that provides reliability and data integrity. |
| [searxng](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/searxng) | A free internet metasearch engine which aggregates results from various search services and databases. Users are neither tracked nor profiled. |
| [valkey](https://github.com/self-hosters-by-night/helm-charts/tree/main/charts/valkey) | A high-performance key/value datastore supporting caching and message queue workloads. |

## Development

```shell
# Update chart dependencies
for dir in charts/*/; do helm dependency update "$dir"; done

# Lint and render every chart
for dir in charts/*/; do helm lint "$dir" --strict; helm template test "$dir"; done

# Install a chart with its CI values against a local cluster
helm install my-release charts/<chart> -n <namespace> -f charts/<chart>/ci/ci-values.yaml
```

The `Helm Chart Testing` workflow lints every chart on each change, then installs changed charts with [chart-testing](https://github.com/helm/chart-testing) on a throwaway k3s cluster. Charts that support the `restricted` Pod Security profile are additionally installed into a namespace enforcing it.
