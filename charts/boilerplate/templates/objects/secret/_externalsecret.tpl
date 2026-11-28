{{/*
ExternalSecret object (External Secrets Operator).

Only the fields provided are rendered; every other ESO default applies (in
particular target.name defaults to the ExternalSecret name and
target.creationPolicy defaults to Owner).

Usage:
{{- include "boilerplate.externalsecret.template" (dict
  "root" .
  "name" "my-secret"                     # optional, defaults to the release fullname
  "namespace" ""                         # optional, defaults to the release namespace
  "secretStoreRef" (dict "kind" "SecretStore" "name" "my-store")
  "target" (dict "name" "my-secret" "creationPolicy" "Owner")  # optional
  "refreshInterval" "1h"                 # optional
  "dataFrom" (list (dict "extract" (dict "key" "path/to/secret")))
  "data" (list (dict "secretKey" "key" "remoteRef" (dict "key" "path/to/secret" "property" "key")))
  "labels" (dict)                        # optional, merged with standard labels
  "annotations" (dict)                   # optional
) }}
*/}}
{{- define "boilerplate.externalsecret.template" -}}
{{- $root := .root -}}
{{- $name := .name | default (include "boilerplate.names.fullname" $root) -}}
{{- if not .secretStoreRef }}{{ fail "boilerplate.externalsecret.template: secretStoreRef is required" }}{{ end }}
apiVersion: external-secrets.io/v1
kind: ExternalSecret
metadata:
  name: {{ $name }}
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
  {{- with .refreshInterval }}
  refreshInterval: {{ . }}
  {{- end }}
  secretStoreRef:
    {{- toYaml .secretStoreRef | nindent 4 }}
  {{- with .target }}
  target:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  {{- with .dataFrom }}
  dataFrom:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  {{- with .data }}
  data:
    {{- toYaml . | nindent 4 }}
  {{- end }}
{{- end -}}
