
{{/*
Security context defaults for containers and pods
Usage: {{ include "boilerplate.securityContext" ( dict "securityContext" .securityContext "global" .Values.global ) }}
*/}}
{{- define "boilerplate.securityContext" -}}
{{- $globalSecurityContext := dict -}}
{{- if and .global (hasKey .global "securityContext") .global.securityContext -}}
{{- $globalSecurityContext = .global.securityContext -}}
{{- end -}}
{{- $securityContext := mergeOverwrite (dict) $globalSecurityContext (.securityContext | default dict) -}}
{{- if $securityContext -}}
securityContext:
  {{- toYaml $securityContext | nindent 2 }}
{{- end -}}
{{- end -}}
