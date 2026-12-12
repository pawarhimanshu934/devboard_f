module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "${var.cluster_name}-vpc"
  cidr = local.vpc_cidr
  azs  = local.availability_zones

  private_subnets = local.private_subnets
  public_subnets  = local.public_subnets
  intra_subnets   = local.intranet_subnets

  enable_dns_support   = true
  enable_dns_hostnames = true

  # Enable NAT Gateway
  enable_nat_gateway = true
  #Single NAT Gateway for all private subnets, saves cost. If you want high availability, set this to false and create a NAT Gateway in each AZ.
  single_nat_gateway = true

  #This public subnet will be used by internet-facing load balancers. 
  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }
  #The private subnets will be used by internal load balancers.
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }

  map_public_ip_on_launch = true

  tags = local.tags
}
