variable "region" {
  type    = string
  default = "us-east-1"
}

variable "cluster_name" {
  type    = string
  default = "eks-observability-1"
}

variable "grafana_admin_password" {
  type    = string
  default = "StrongPassword123!"
}