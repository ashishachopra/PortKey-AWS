resource "kubernetes_namespace" "portkey" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_secret" "docker_creds" {
  metadata {
    name      = "portkeyenterpriseregistrycredentials"
    namespace = var.namespace
  }

  type = "kubernetes.io/dockerconfigjson"

  data = {
    ".dockerconfigjson" = jsonencode({
      auths = {
        "https://index.docker.io/v1/" = {
          username = var.docker_username
          password = var.docker_password
        }
      }
    })
  }
}

resource "helm_release" "portkey_gateway" {
  name       = "portkey-gateway"
  namespace  = var.namespace
  repository = "https://portkey-ai.github.io/helm"
  chart      = "gateway"
  values     = [file("${path.module}/gateway-values.yaml")]
}
