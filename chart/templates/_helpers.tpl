{{/*
Expand the name of the chart.
*/}}
{{- define "nexus.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "nexus.fullname" -}}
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
{{- define "nexus.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "nexus.labels" -}}
helm.sh/chart: {{ include "nexus.chart" . }}
{{ include "nexus.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels - matches the labels used by the upstream chart services
*/}}
{{- define "nexus.selectorLabels" -}}
{{- if and .Values.upstream .Values.upstream.nameOverride }}
app.kubernetes.io/name: {{ .Values.upstream.nameOverride }}
{{- else }}
app.kubernetes.io/name: {{ include "nexus.name" . }}
{{- end }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "nexus.serviceAccountName" -}}
{{- if .Values.upstream }}
  {{- if .Values.upstream.serviceAccount.enabled }}
  {{- default (include "nexus.fullname" .) .Values.upstream.serviceAccount.name }}
  {{- else }}
  {{- default "default" .Values.upstream.serviceAccount.name }}
  {{- end }}
{{- else if .Values.serviceAccount }}
  {{- if .Values.serviceAccount.enabled }}
  {{- default (include "nexus.fullname" .) .Values.serviceAccount.name }}
  {{- else }}
  {{- default "default" .Values.serviceAccount.name }}
  {{- end }}
{{- else }}
  {{- "default" }}
{{- end }}
{{- end }}

{{/*
Get the name of the upstream statefulset
*/}}
{{- define "nexus.statefulsetName" -}}
{{- printf "%s-%s" .Values.upstream.fullnameOverride .Values.upstream.statefulset.name }}
{{- end }}

{{/*
Get the name of the upstream service
*/}}
{{- define "nexus.serviceName" -}}
{{- if and .Values.upstream .Values.upstream.fullnameOverride }}
{{- .Values.upstream.fullnameOverride }}
{{- else }}
{{- include "nexus.fullname" . }}
{{- end }}
{{- end }}

{{/*
Get the admin password secret name
*/}}
{{- define "nexus.adminSecretName" -}}
{{- if and .Values.upstream .Values.upstream.nameOverride }}
{{- printf "%s-adminsecret" .Values.upstream.nameOverride }}
{{- else }}
{{- printf "%s-adminsecret" (include "nexus.fullname" .) }}
{{- end }}
{{- end }}

