{{- define "ldn.name" -}}
{{ .Chart.Name }}
{{- end }}

{{ define "ldn.fullname" -}}
{{ printf "%s-%s" .Release.Name .Chart.Name }}
{{- end }}

{{ define "ldn.labels" -}}
app.kubernetes.io/name: {{ include "ldn.name" . }}
app.kubernetes.io/managed-by: Helm
{{- end }}