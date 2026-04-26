# Returns the VPC ID.
output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

# Returns the public subnet ID.
output "public_subnet_id" {
  description = "ID of the created public subnet"
  value       = aws_subnet.public.id
}