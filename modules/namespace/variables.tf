variable "name" {
  type = string
}

variable "create_rbac" {
  type    = bool
  default = true
}

variable "create_limits" {
  type    = bool
  default = true
}

variable "rq_hard" {
  type = map(string)
  default = {
    pods              = "20"
    "requests.cpu"    = "1"
    "requests.memory" = "1Gi"
    "limits.cpu"      = "2"
    "limits.memory"   = "2Gi"
  }
}

variable "lr_default_request_cpu" {
  type    = string
  default = "100m"
}

variable "lr_default_request_memory" {
  type    = string
  default = "128Mi"
}

variable "lr_default_limit_cpu" {
  type    = string
  default = "500m"
}

variable "lr_default_limit_memory" {
  type    = string
  default = "512Mi"
}

variable "rbac_sa" {
  type    = string
  default = "dev-sa"
}

variable "rbac_role_rules" {
  type = list(object({
    api_groups = list(string)
    resources  = list(string)
    verbs      = list(string)
  }))
  default = [
    {
      api_groups = [""]
      resources  = ["pods", "services", "configmaps"]
      verbs      = ["get", "list", "watch", "create", "update", "delete"]
    },
    {
      api_groups = ["apps"]
      resources  = ["deployments", "replicasets"]
      verbs      = ["get", "list", "watch", "create", "update", "delete"]
    }
  ]
}
