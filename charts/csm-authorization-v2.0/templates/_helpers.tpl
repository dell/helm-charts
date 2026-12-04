{{/*
Namespace for all resources to be installed into
If not defined in values file then the helm release namespace is used
By default this is not set so the helm release namespace will be used
*/}}

{{- define "custom.namespace" -}}
	{{ .Values.namespace | default .Release.Namespace }}
{{- end -}}

{{/*
Return true if proxy-server metrics is enabled
*/}}
{{- define "csm-authorization.isMetricsEnabled" -}}
{{- if hasKey .Values.authorization "metrics" -}}
  {{- if (eq .Values.authorization.metrics.enabled true) -}}
      {{- true -}}
  {{- else -}}
      {{- false -}}
  {{- end -}}
{{- else -}}
  {{- false -}}
{{- end -}}
{{- end -}}

{{/*
Resolve a service image while preserving compatibility with pre-v2.7.0 values files.
Authorization services fall back to the consolidated authorization image.
*/}}
{{- define "csm-authorization.serviceImage" -}}
{{- $images := .root.Values.authorization.images -}}
{{- $value := "" -}}
{{- if hasKey $images .legacyKey -}}
  {{- $legacy := index $images .legacyKey -}}
  {{- if kindIs "map" $legacy -}}
    {{- $value = $legacy.image | default "" -}}
  {{- else if $legacy -}}
    {{- $value = $legacy -}}
  {{- end -}}
{{- end -}}
{{- if not $value -}}
  {{- $value = index $images "authorization" | default "" -}}
{{- end -}}
{{- $value -}}
{{- end -}}
