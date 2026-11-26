resource "aws_security_group" "this" {
  name        = var.security_group_name
  description = "Security group managed by Terraform module"
  vpc_id      = var.vpc_id

  tags = {
    Name        = var.security_group_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
