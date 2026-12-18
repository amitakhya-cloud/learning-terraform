resource "aws_instance" "tf_instance" {
  ami                         = "ami-06259b63260eddc13"
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [data.terraform_remote_state.custom_sg.outputs.custom_sg]
  subnet_id                   = data.terraform_remote_state.custom_network.outputs.public_subnet_id
  associate_public_ip_address = true
  key_name                    = "amit-icloud"
}