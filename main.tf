terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.29"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

module "ns" {
  source        = "./modules/namespace"
  name          = var.namespace_name
  create_limits = true
  create_rbac   = true
}
