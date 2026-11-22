output "ec2" {
    value = aws_instance.tf_instance.id
}
output "ec2_ip" {
  value = aws_instance.tf_instance.public_ip
}