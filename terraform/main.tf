terraform {
  required_version = ">= 1.0.0"
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}

resource "kubernetes_deployment" "app" {
  metadata {
    name = "web-app-terraform"
  }
  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "web"
      }
    }
    template {
      metadata {
        labels = {
          app = "web"
        }
      }
      spec {
        container {
          image = "vulnerable-web-app:1"
          name  = "vulnerable-app"
          
          security_context {
            privileged = true # Saltará en Conftest
          }
        }
      }
    }
  }
}
