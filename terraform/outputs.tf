# Displays all created EC2 instance IDs.
output "ec2_instance_ids" {
  description = "IDs of the EC2 instances"
  value       = module.ec2.instance_ids
}

# Displays all public IPs used to connect to the EC2 instances.
output "ec2_public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value       = module.ec2.public_ips
}

# Displays the name of the created S3 bucket.
output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = module.s3.bucket_name
}

# Displays the ARN of the created S3 bucket.
output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = module.s3.bucket_arn
}

# Displays the security group ID attached to the EC2 instances.
output "security_group_id" {
  description = "ID of the EC2 security group"
  value       = module.security_group.security_group_id
}

# Displays the IAM role name attached to the EC2 instances.
output "iam_role_name" {
  description = "Name of the IAM role attached to EC2"
  value       = module.iam.role_name
}