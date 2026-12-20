Things to Install within Cluster

1) Install Argo CD inside cluster via terraform

2) Install Envoy Gateway via helm inside cluster ( Use ArgoCD for this installation at later stage )

helm install eg oci://docker.io/envoyproxy/gateway-helm --version v1.10.1 -n envoy-gateway-system --create-namespace

kubectl wait --timeout=5m -n envoy-gateway-system deployment/envoy-gateway --for=condition=Available

3) Install External Secrets via helm inside cluster ( Use ArgoCD for this installation at later stage )

helm repo add external-secrets https://charts.external-secrets.io

helm install external-secrets \
   external-secrets/external-secrets \
    -n external-secrets \
    --create-namespace \
    --set serviceAccount.name="external-secrets-sa"
