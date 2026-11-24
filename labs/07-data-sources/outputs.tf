output "ami_id" {
  description = "AMI ID selected by the data source"
  value       = data.aws_ami.amazon_linux.id
}

output "ami_name" {
  description = "Name of the selected AMI"
  value       = data.aws_ami.amazon_linux.name
}

output "ami_architecture" {
  description = "Architecture of the selected AMI"
  value       = data.aws_ami.amazon_linux.architecture
}