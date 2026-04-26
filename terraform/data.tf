# Retrieves the default VPC in the selected AWS region.
data "aws_vpc" "default" {
  default = true
}

# Retrieves the default subnets associated with the default VPC.
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}