# Creates the networking resources for the project.
module "vpc" {
  source = "./modules/vpc"

  project_name       = var.project_name
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
  common_tags        = var.common_tags
}

# Creates the S3 bucket used by the project.
module "s3" {
  source = "./modules/s3"

  project_name = var.project_name
  bucket_name  = var.bucket_name
  common_tags  = var.common_tags
}

# Creates the IAM role and instance profile for the EC2 instances.
module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
  bucket_name  = module.s3.bucket_name
  common_tags  = var.common_tags
}

# Creates the security group used to control EC2 network access.
module "security_group" {
  source = "./modules/security_group"

  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
  ssh_cidr     = var.ssh_cidr
  common_tags  = var.common_tags
}

# Creates multiple EC2 instances and attaches IAM and security group resources.
module "ec2" {
  source = "./modules/ec2"

  project_name         = var.project_name
  servers              = var.servers
  key_name             = var.key_name
  subnet_id            = module.vpc.public_subnet_id
  security_group_id    = module.security_group.security_group_id
  iam_instance_profile = module.iam.instance_profile_name
  common_tags          = var.common_tags
}