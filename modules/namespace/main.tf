resource "kubernetes_namespace" "this" {
  metadata { name = var.name }
}

resource "kubernetes_resource_quota" "rq" {
  count = var.create_limits ? 1 : 0
  metadata {
    name      = "rq-${var.name}"
    namespace = kubernetes_namespace.this.metadata[0].name
  }
  spec {
    hard = var.rq_hard
  }
}

resource "kubernetes_limit_range" "lr" {
  count = var.create_limits ? 1 : 0
  metadata {
    name      = "limits-${var.name}"
    namespace = kubernetes_namespace.this.metadata[0].name
  }
  spec {
    limit {
      type = "Container"
      default = {
        cpu    = var.lr_default_limit_cpu
        memory = var.lr_default_limit_memory
      }
      default_request = {
        cpu    = var.lr_default_request_cpu
        memory = var.lr_default_request_memory
      }
    }
  }
}

resource "kubernetes_service_account" "sa" {
  count = var.create_rbac ? 1 : 0
  metadata {
    name      = var.rbac_sa
    namespace = kubernetes_namespace.this.metadata[0].name
  }
}

resource "kubernetes_role" "role" {
  count = var.create_rbac ? 1 : 0
  metadata {
    name      = "dev-role"
    namespace = kubernetes_namespace.this.metadata[0].name
  }

  dynamic "rule" {
    for_each = var.rbac_role_rules
    content {
      api_groups = rule.value.api_groups
      resources  = rule.value.resources
      verbs      = rule.value.verbs
    }
  }
}

resource "kubernetes_role_binding" "rb" {
  count = var.create_rbac ? 1 : 0
  metadata {
    name      = "dev-rb"
    namespace = kubernetes_namespace.this.metadata[0].name
  }
  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.role[0].metadata[0].name
  }
  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.sa[0].metadata[0].name
    namespace = kubernetes_namespace.this.metadata[0].name
  }
}
