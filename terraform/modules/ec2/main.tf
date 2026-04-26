# Creates multiple EC2 instances for the project.
resource "aws_instance" "app_server" {
  for_each = var.servers

  ami                         = each.value.ami_id
  instance_type               = each.value.instance_type
  key_name                    = var.key_name
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  iam_instance_profile        = var.iam_instance_profile
  associate_public_ip_address = true

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project_name}-${each.key}"
      Role = each.key
    }
  )
}