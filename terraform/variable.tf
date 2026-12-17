variable "region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "us-east-1"

}

variable "cluster_name" {
  description = "The name of the EKS cluster."
  type        = string
  default     = "devboard-cluster"

}

variable "kubernetes_version" {
  description = "The version of Kubernetes to use for the EKS cluster."
  type        = string
  default     = "1.33"

}

variable "node_instance_type" {
  description = "The EC2 instance type for the EKS worker nodes."
  type        = string
  default     = "t3.medium"

}

variable "minimum_node_size" {
  description = "The minimum number of nodes in the EKS managed node group."
  type        = number
  default     = 2

}

variable "maximum_node_size" {
  description = "The maximum number of nodes in the EKS managed node group."
  type        = number
  default     = 4

}

variable "desired_node_size" {
  description = "The desired number of nodes in the EKS managed node group."
  type        = number
  default     = 2

}

variable "node_disk_size" {
  description = "The disk size (in GB) for the EKS worker nodes."
  type        = number
  default     = 20

}

variable "secret_name" {
  description = "The name of the secret."
  type        = string
  default     = "devboard/postgres"

}

variable "argocd_chart_version" {
  description = "The version of the ArgoCD Helm chart to deploy."
  type        = string
  default     = "10.20.12"
}