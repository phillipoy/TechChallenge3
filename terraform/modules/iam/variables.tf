# Project name used for IAM resource names.
variable "project_name" {
  description = "Name used for IAM resources"
  type        = string
}

# S3 bucket name used inside the IAM policy.
variable "bucket_name" {
  description = "S3 bucket name that EC2 can access"
  type        = string
}

# Common tags passed from the root module.
variable "common_tags" {
  description = "Common tags applied to IAM resources"
  type        = map(string)
}