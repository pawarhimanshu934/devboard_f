resource "helm_release" "argocd" {
  name       = "argocd"
  chart      = "argo-cd"
  repository = "https://argoproj.github.io/argo-helm"
  version    = var.argocd_chart_version

  namespace        = "argocd"
  create_namespace = true

  wait    = true
  timeout = 900 #15 minutes wait time for argoCD installation

  cleanup_on_fail = true
  atomic          = true
  #Helm automatically rolls back/cleans up if a chart fails to become ready before timeout.

  values = [
    yamlencode({
      server = {
        service = {
          type = "ClusterIP"
        }
      }

      configs = {
        params = {
          "server.insecure" = true
        }
      }
    })
  ]

  depends_on = [module.eks]

}
