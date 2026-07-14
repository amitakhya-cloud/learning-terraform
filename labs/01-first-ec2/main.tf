resource "aws_instance" "first_instance" {
  instance_type = "t3.micro"
  ami           = "ami-06259b63260eddc13"
}