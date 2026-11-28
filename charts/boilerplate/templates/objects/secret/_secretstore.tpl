{{/*
SecretStore object (External Secrets Operator).

The provider block is passed through verbatim, so any ESO provider can be
used.

Usage:
{{- include "boilerplate.secretstore.template" (dict
  "root" .
  "name" "my-store"
  "provider" (dict
    "vault" (dict
      "server" "https://vault.example.com"
      "path" "kv"
      "version" "v2"
      "auth" (dict
        "kubernetes" (dict
          "mountPath" "kubernetes"
          "role" "my-role"
          "serviceAccountRef" (dict "name" "my-sa")
        )
      )
    )
  )
  "namespace" ""       # optional, defaults to the release namespace
  "labels" (dict)      # optional, merged with standard labels
  "annotations" (dict) # optional
) }}
*/}}
{{- define "boilerplate.secretstore.template" -}}
{{- $root := .root -}}
{{- if not .name }}{{ fail "boilerplate.secretstore.template: name is required" }}{{ end }}
{{- if not .provider }}{{ fail "boilerplate.secretstore.template: provider is required" }}{{ end }}
apiVersion: external-secrets.io/v1
kind: SecretStore
metadata:
  name: {{ .name }}
  {{- with .namespace }}
  namespace: {{ . | quote }}
  {{- end }}
  labels:
    {{- include "boilerplate.labels.standard" $root | nindent 4 }}
    {{- with .labels }}
    {{- toYaml . | nindent 4 }}
    {{- end }}
  {{- with .annotations }}
  annotations:
    {{- toYaml . | nindent 4 }}
  {{- end }}
spec:
  provider:
    {{- toYaml .provider | nindent 4 }}
{{- end -}}
