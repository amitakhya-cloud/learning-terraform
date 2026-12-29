# This security group belongs to the VPC created by Lab 02.
# Egress allows instances to initiate outbound connections.
resource "aws_security_group" "custom_sg" {
  name   = "custom_sg"
  vpc_id = data.terraform_remote_state.custom_network.outputs.vpc_id
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Keep SSH limited to the operator's public IP, passed as an input variable.
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_cidr]
  }
  # HTTP is public so browsers can reach the demo Nginx server on port 80.
  ingress {
    description = "Allow public HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
