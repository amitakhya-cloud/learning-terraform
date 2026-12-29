# Launch the demo EC2 instance in Lab 02's public subnet.
# The subnet and security-group IDs are read from their independent remote states.
resource "aws_instance" "tf_instance" {
  ami                         = "ami-06259b63260eddc13"
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [data.terraform_remote_state.custom_sg.outputs.custom_sg]
  subnet_id                   = data.terraform_remote_state.custom_network.outputs.public_subnet_id
  associate_public_ip_address = true
  key_name                    = "amit-icloud"
}