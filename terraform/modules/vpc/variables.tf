# Project name used for VPC resource names.
variable "project_name" {
  description = "Name used for VPC resources"
  type        = string
}

# CIDR block for the VPC.
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

# CIDR block for the public subnet.
variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

# Availability zone for the public subnet.
variable "availability_zone" {
  description = "Availability zone for the public subnet"
  type        = string
}

# Common tags passed from the root module.
variable "common_tags" {
  description = "Common tags applied to VPC resources"
  type        = map(string)
}