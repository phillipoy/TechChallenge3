# AWS region where all resources will be deployed.
variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

# Project name used for consistent resource naming and tagging.
variable "project_name" {
  description = "Name used for tagging and naming resources"
  type        = string
  default     = "techchallenge3"
}

# List of EC2 servers Terraform will create.
variable "servers" {
  description = "Map of EC2 servers to create"
  type = map(object({
    ami_id        = string
    instance_type = string
  }))
}

# Existing AWS key pair used for SSH access.
variable "key_name" {
  description = "Existing AWS key pair name used to SSH into the EC2 instances"
  type        = string
}

# CIDR block allowed to connect to the instances over SSH.
variable "ssh_cidr" {
  description = "IP range allowed to SSH into the EC2 instances"
  type        = string
  default     = "0.0.0.0/0"
}

# Globally unique name for the S3 bucket.
variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}

# CIDR block for the custom VPC.
variable "vpc_cidr" {
  description = "CIDR block for the custom VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# CIDR block for the public subnet.
variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# Availability zone where the public subnet will be created.
variable "availability_zone" {
  description = "Availability zone for the public subnet"
  type        = string
  default     = "us-east-1a"
}

# Common tags applied to all supported AWS resources.
variable "common_tags" {
  description = "Common tags applied to all project resources"
  type        = map(string)

  default = {
    Project     = "techchallenge3"
    Environment = "dev"
    ManagedBy   = "Terraform"
    Owner       = "Phillip"
  }
}