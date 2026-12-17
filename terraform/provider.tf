provider "aws" {
  region = var.region
  
}

provider "helm" {
  kubernetes = {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      args        = ["eks", "get-token", "--cluster-name", module.eks.cluster_name, "--region", var.region]
      command     = "aws"
    }
  }
}

# Using DataSource block to fetch the current AWS account ID
data "aws_caller_identity" "current" {}

# Using DataSource block to fetch all available AZs in the current region
data "aws_availability_zones" "available" {
    state = "available"
    filter {
      name = "opt-in-status"
      values = ["opt-in-not-required"]
    }
}

# Using locals to define commonly used values
locals {
  availability_zones = slice(data.aws_availability_zones.available.names, 0, 3)
  account_id = data.aws_caller_identity.current.account_id

  vpc_cidr = "10.0.0.0/16"
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
  intranet_subnets = ["10.0.7.0/24", "10.0.8.0/24", "10.0.9.0/24"]

  tags = {
    Project = "devboard"
    ManagedBy = "Terraform"
    Cluster = var.cluster_name
  }
}