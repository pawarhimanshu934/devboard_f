provider "aws" {
  region = var.region
  
}

data "aws_caller_identity" "current" {}

locals {
  bucket_name = coalesce(var.bucket_name, "devboard-tfstate-${data.aws_caller_identity.current.account_id}-${var.region}")

  tags = {
    Project = "devboard"
    ManagedBy = "Terraform"
    Layer = "bootstrap"
  }
}