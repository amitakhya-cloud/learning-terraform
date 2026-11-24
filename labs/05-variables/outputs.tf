output "ec2" {
  value = aws_instance.tf_instance.id
}
output "ec2_public_ip" {
  description = "Public IP of EC2 Instance"
  value       = aws_instance.tf_instance.public_ip
}
output "ec2_dns" {
  description = "Public DNS of EC2 instance"
  value       = aws_instance.tf_instance.public_dns
}