# Project name used for S3 bucket tags.
variable "project_name" {
  description = "Name used for S3 tags"
  type        = string
}

# Unique name assigned to the S3 bucket.
variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}

# Common tags passed from the root module.
variable "common_tags" {
  description = "Common tags applied to S3 resources"
  type        = map(string)
}