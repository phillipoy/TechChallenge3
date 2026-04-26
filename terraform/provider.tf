terraform {
  required_version = ">= 1.5.0"

  # Defines the AWS provider required for this project.
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configures AWS as the cloud provider and sets the deployment region.
provider "aws" {
  region = var.aws_region
}