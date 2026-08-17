{{- define "client-backend.fullname" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "client-backend.labels" -}}
app: {{ include "client-backend.fullname" . }}
stage: {{ .Values.labels.stage }}
{{- end -}}
