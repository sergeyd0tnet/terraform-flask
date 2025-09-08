output "name" { value = kubernetes_namespace.this.metadata[0].name }
output "sa_name" { value = try(kubernetes_service_account.sa[0].metadata[0].name, null) }
