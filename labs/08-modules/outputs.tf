output "security_group_id" {
  description = "ID of the application security group"
  value       = module.application_sg.security_group_id
}
output "security_group_name" {
  description = "Name of the application security group"
  value       = module.application_sg.security_group_name
}