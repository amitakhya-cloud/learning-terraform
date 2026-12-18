# module "application_sg" {
#   source = "./modules/security-group"

#   vpc_id              = data.terraform_remote_state.custom_network.outputs.vpc_id
#   security_group_name = var.security_group_name
#   environment         = var.environment
# }
module "security_groups" {
  source   = "./modules/security-group"
  for_each = var.environments

  vpc_id              = data.terraform_remote_state.custom_network.outputs.vpc_id
  environment         = each.value
  security_group_name = "learning-terraform-${each.value}-sg"
}