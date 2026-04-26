# Project name used for EC2 naming and tags.
variable "project_name" {
  description = "Name used for EC2 resources"
  type        = string
}

# Map of EC2 servers Terraform will create.
variable "servers" {
  description = "Map of EC2 servers to create"
  type = map(object({
    ami_id        = string
    instance_type = string
  }))
}

# Existing AWS key pair for SSH access.
variable "key_name" {
  description = "Existing AWS key pair name"
  type        = string
}

# Subnet where the EC2 instances will be created.
variable "subnet_id" {
  description = "Subnet ID where EC2 will be launched"
  type        = string
}

# Security group attached to the EC2 instances.
variable "security_group_id" {
  description = "Security group attached to EC2"
  type        = string
}

# IAM instance profile attached to the EC2 instances.
variable "iam_instance_profile" {
  description = "IAM instance profile attached to EC2"
  type        = string
}

# Common tags passed from the root module.
variable "common_tags" {
  description = "Common tags applied to EC2 resources"
  type        = map(string)
}