# Karakeep

## Features

- **Knowledge Management**: Organize bookmarks, articles, and web content
- **AI-Powered**: Automatic tagging, summarization, and content analysis
- **Web Crawler**: Capture full pages, screenshots, and videos
- **Search**: Full-text search with MeiliSearch integration
- **OCR**: Extract text from images
- **Authentication**: OAuth and password-based authentication
- **S3 Storage**: Compatible with S3-like object storage
- **Webhooks**: Notification system for events

## Install

```shell
helm repo add self-hosters-by-night https://self-hosters-by-night.github.io/helm-charts
helm repo update self-hosters-by-night
helm install karakeep self-hosters-by-night/karakeep
```

## Notes

- The chart does not create the application Secrets. Enabling `externalSecrets.enabled` renders a `SecretStore` and `ExternalSecret`s (through the boilerplate library) that sync the KV paths `externalSecrets.kvPath` and `externalSecrets.meilisearchKvPath` into the release Secret and the Meilisearch master-key Secret. The SecretStore name and server (`externalSecrets.secretStore.name` and `externalSecrets.secretStore.server`) are required when the integration is enabled. Otherwise provide those Secrets yourself.
