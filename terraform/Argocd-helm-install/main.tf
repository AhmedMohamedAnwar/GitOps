terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "kind-gitops-cluster"
}

provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
    config_context = "kind-gitops-cluster"
  }
}

resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "10.20.0"
  namespace        = "argocd"
  create_namespace = true

  values = [
    file("${path.module}/argocd-helm.yaml")
  ]
}