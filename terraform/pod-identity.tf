module "aws_ebs_csi_pod_identity" {
  source = "terraform-aws-modules/eks-pod-identity/aws"

  name = "${module.eks.cluster_name}-ebs-csi"

  attach_aws_ebs_csi_policy             = true
  external_secrets_kms_decrypt_all_keys = false

  associations = {
    this = {
      cluster_name    = module.eks.cluster_name
      namespace       = "kube-system"
      service_account = "ebs-csi-controller-sa"
    }
  }

  tags = local.tags
}


module "external_secrets_pod_identity" {
  source = "terraform-aws-modules/eks-pod-identity/aws"

  name = "${module.eks.cluster_name}-external-secrets"

  attach_external_secrets_policy        = true
  external_secrets_ssm_parameter_arns   = []
  external_secrets_secrets_manager_arns = ["arn:aws:secretsmanager:${var.region}:${local.account_id}:secret:devboard/*"]
  external_secrets_create_permission    = false

  associations = {
    this = {
      cluster_name    = module.eks.cluster_name
      namespace       = "external-secrets"
      service_account = "external-secrets-sa"   
      #enure your service account name matches with the service account name you gave during external secret operator installation.
    }
  }

  tags = local.tags
}

# Setup pod identity when your k8 manifest are ready to be deployed. 
# Pod identity allow your k8 resources (pods/deployments/statefulsets, etc) to assume IAM roles and access AWS resources securely without needing to manage AWS credentials directly inside k8 manifest/application code.

# Ex : External Secrets Operator (ESO) need pod-identity to access secrets present in AWS secrets manager.
# Ex : AWS EBS CSI Driver need pod-identity to access ebs volumes, so that statefulsets pods can attach volumes to nodes.

# Within Pod identity, you create role and associate it with service account in particular namespace. So pods running under that service account will have IAM role.


# If you're creating eks cluster in terraform where you're using aws-ebs-csi-driver, which is used for provisioning ebs volumes for stateful pods.
# you will need to setup IAM role for it by configuring pod-identity.
# Without IAM role in Pod identity, aws-ebs-csi-driver will be hanging because it has no IAM role to access aws resources. 
# Your Cluster creation will be stuck in progress on ebs creation and eventually timeout. 

# Solution 1: 
# temporarily remove aws-ebs-csi-driver = {} from addons in eks.tf and re-run terraform apply. 
# Add this driver maunally from aws console. 

# Solution 2:
# Create pod-identity.tf file and add the role for aws ebs csi driver. 


# External Secrets Operator (ESO) Installation command:

# helm install external-secrets \
#   external-secrets/external-secrets \
#   -n external-secrets \
#   --create-namespace \
#   --set serviceAccount.name="external-secrets-sa" 