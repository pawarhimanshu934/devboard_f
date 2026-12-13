module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version

  # Set to true to enable public access to the EKS cluster endpoint. Default is true.
  endpoint_public_access = true

  # Optional: Adds the current caller identity as an administrator via cluster access entry
  enable_cluster_creator_admin_permissions = true

  #These two arguments turn on EKS control plane logging to AWS CloudWatch and automatically delete those logs after 7 days to control costs.
  enabled_log_types                      = ["audit", "authenticator"]
  cloudwatch_log_group_retention_in_days = 7

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  addons = {
    coredns    = {}
    kube-proxy = {}

    vpc-cni = {
      before_compute = true
    }

    eks-pod-identity-agent = {
      before_compute = true
    }

    metrics-server     = {}
    # aws-ebs-csi-driver = {}

  }

  # EKS Managed Node Group(s)
  eks_managed_node_groups = {
    default = {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = [var.node_instance_type]


      min_size     = var.minimum_node_size
      max_size     = var.maximum_node_size
      desired_size = var.desired_node_size

      block_device_mappings = {
        xvda = {
          device_name = "/dev/xvda"
          ebs = {
            volume_size           = var.node_disk_size
            volume_type           = "gp3"
            encrypted             = true
            delete_on_termination = true
          }
        }
      }

      tags = {
        NodeGroup = "default"
      }

    }
  }
  tags = local.tags
}


# • enabled_log_types = ["audit", "authenticator"]: Tells EKS which control plane logs to send to CloudWatch:
# • audit: Records every API request made to your cluster (who ran what kubectl command or API call, when, and from where). Useful for security and compliance.
# • authenticator: Records IAM authentication attempts (helps debug Unauthorized or Forbidden errors when users or nodes try to connect).



# block_device_mappings 
# Keep it	: Sets custom disk size (var.node_disk_size), uses faster/cheaper gp3 EBS volumes, encrypts the disk at rest (encrypted = true), and cleans up the disk when the node terminates (delete_on_termination = true).
# Remove it	: Nodes launch with a 20 GiB root volume using the AMI's default settings. Works fine for small apps, though pulling several large Docker images can fill up 20 GiB quickly (DiskPressure errors).
