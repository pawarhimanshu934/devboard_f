output "bucket_name" {
  description = "S3 bucket name"
  value = aws_s3_bucket.state.bucket
}

output "backend_hcl" {
  description = "Terraform backend configuration in HCL format"
  value = <<-EOT
      bucket         = "${aws_s3_bucket.state.bucket}"
      key            = "terraform.tfstate"
      region        = "${var.region}"
      encrypt        = true
      use_lockfile    = true
    # S3-native state locking, GA since Terraform 1.11. Replaced the DynamoDB lock table.

  EOT
}