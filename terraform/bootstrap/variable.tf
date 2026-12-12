variable "bucket_name" {
  description = "The name of the S3 bucket to create. If not provided, a default name will be generated."
  type        = string
  default     = null
  
}

variable "region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "us-east-1"
  
}

variable "force_destroy" {
  description = "Allow `terraform destroy` to delete the bucket even when it still contains state files. True is right for a teaching account; never set it in production."
  type        = bool
  default     = true
  
}