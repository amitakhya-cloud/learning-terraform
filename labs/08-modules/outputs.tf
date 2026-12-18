# output "security_group_id" {
#   description = "ID of the application security group"
#   value       = module.application_sg.security_group_id
# }
# output "security_group_name" {
#   description = "Name of the application security group"
#   value       = module.application_sg.security_group_name
# }
output "security_group_ids" {
  description = "IDs of all application security groups"
  value = {
    for env, sg in module.security_groups :
    env => sg.security_group_id
  }
}

output "security_group_names" {
  description = "Names of all application security groups"
  value = {
    for env, sg in module.security_groups :
    env => sg.security_group_name
  }
}
