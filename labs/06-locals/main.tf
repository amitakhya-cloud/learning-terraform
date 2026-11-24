resource "aws_instance" "tf_instance" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  vpc_security_group_ids      = [data.terraform_remote_state.custom_sg.outputs.custom_sg]
  subnet_id                   = data.terraform_remote_state.custom_network.outputs.public_subnet_id
  associate_public_ip_address = var.associate_public_ip_address
  key_name                    = var.key_name

  tags = merge(local.common_tags, {
    Name = "${local.project_name}-${local.environment}-ec2"
  })
}