# Returns all EC2 instance IDs.
output "instance_ids" {
  description = "IDs of the EC2 instances"
  value = {
    for name, instance in aws_instance.app_server :
    name => instance.id
  }
}

# Returns all EC2 public IP addresses.
output "public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value = {
    for name, instance in aws_instance.app_server :
    name => instance.public_ip
  }
}