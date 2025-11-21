resource "kubernetes_config_map" "grafana_dashboards" {
  depends_on = [helm_release.prometheus]

  metadata {
    name      = "custom-dashboards"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }

  data = {
    "custom-dashboard.json" = <<EOT
{
  "title": "EKS Observability Dashboard",
  "panels": [
    { "type": "graph", "title": "CPU Usage" },
    { "type": "graph", "title": "Memory Usage" }
  ]
}
EOT
  }
}