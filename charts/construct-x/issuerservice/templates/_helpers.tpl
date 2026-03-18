{{/*
Expand the name of the chart.
*/}}
{{- define "issuerservice.name" -}}
{{- default .Chart.Name .Values.nameOverride | replace "+" "_"  | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "issuerservice.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "issuerservice.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Issuerservice Common labels
*/}}
{{- define "issuerservice.labels" -}}
helm.sh/chart: {{ include "issuerservice.chart" . }}
{{ include "issuerservice.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: edc-issuerservice
app.kubernetes.io/part-of: edc
{{- end }}

{{/*
Issuerservice Selector labels
*/}}
{{- define "issuerservice.selectorLabels" -}}
app.kubernetes.io/name: {{ include "issuerservice.name" . }}-issuerservice
app.kubernetes.io/instance: {{ .Release.Name }}-issuerservice
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "issuerservice.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "issuerservice.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Statuslist URL
*/}}
{{- define "issuerservice.url.statuslist" -}}
{{- if .Values.issuerservice.url.statuslist }}{{/* if statuslist api url has been specified explicitly */}}
{{- .Values.issuerservice.url.statuslist }}
{{- else }}{{/* else when statuslist api url has not been specified explicitly */}}
{{- with (index .Values.issuerservice.ingresses 0) }}
{{- if .enabled }}{{/* if ingress enabled */}}
{{- if .tls.enabled }}{{/* if TLS enabled */}}
{{- printf "https://%s" .hostname -}}
{{- else }}{{/* else when TLS not enabled */}}
{{- printf "http://%s" .hostname -}}
{{- end }}{{/* end if tls */}}
{{- else }}{{/* else when ingress not enabled */}}
{{- printf "http://%s-issuerservice:%v" ( include "issuerservice.fullname" $ ) $.Values.issuerservice.endpoints.statuslist.port -}}
{{- end }}{{/* end if ingress */}}
{{- end }}{{/* end with ingress */}}
{{- end }}{{/* end if .Values.issuerservice.url.statuslist */}}
{{- end }}
