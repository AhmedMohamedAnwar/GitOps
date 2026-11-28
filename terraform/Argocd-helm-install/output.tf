# --- Argo CD ---
output "argocd_url_http" {
  description = "Argo CD UI (HTTP, works with server.insecure=true)"
  value       = "http://localhost:30080"
}

output "argocd_url_https" {
  description = "Argo CD UI (HTTPS)"
  value       = "https://localhost:30443"
}

output "argocd_release_status" {
  description = "Helm release status"
  value       = helm_release.argocd.status
}

output "argocd_chart_version" {
  description = "Deployed Argo CD chart version"
  value       = helm_release.argocd.version
}

output "argocd_admin_password_command" {
  description = "Command to fetch the initial admin password"
  value       = "kubectl --context kind-local-dev-cluster -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d"
}