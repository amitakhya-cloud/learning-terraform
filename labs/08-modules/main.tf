module "application_sg" {
  source = "./modules/security-group"

  vpc_id              = data.terraform_remote_state.custom_network.outputs.vpc_id
  security_group_name = var.security_group_name
  environment         = var.environment
}
