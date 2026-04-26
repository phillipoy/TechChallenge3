# Project name used for security group naming and tags.
variable "project_name" {
  description = "Name used for security group resources"
  type        = string
}

# VPC where the security group will be created.
variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}

# CIDR block allowed to access EC2 through SSH.
variable "ssh_cidr" {
  description = "IP range allowed to SSH into EC2"
  type        = string
}

# Common tags passed from the root module.
variable "common_tags" {
  description = "Common tags applied to security group resources"
  type        = map(string)
}