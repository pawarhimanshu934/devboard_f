output "vpc_name" {
  description = "VPC Name"
  value       = module.vpc.name

}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id

}

output "public_subnets" {
  description = "Public Subnets"
  value       = module.vpc.public_subnets
}

output "private_subnets" {
  description = "Private Subnets"
  value       = module.vpc.private_subnets

}

output "cluster_endpoint" {
  description = "EKS Cluster Endpoint"
  value       = module.eks.cluster_endpoint

}

output "cluster_name" {
  description = "EKS Cluster Name"
  value       = module.eks.cluster_name

}

output "cluster_version" {
  description = "EKS Cluster Version"
  value       = module.eks.cluster_version

}

output "configure_kubectl" {
  description = "Point kubectl at the new cluster"
  value       = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region}"
}

