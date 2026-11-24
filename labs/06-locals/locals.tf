locals {
  project_name = "learning-terraform"
  environment  = "dev"
  owner        = "amit"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    Owner       = local.owner
    ManagedBy   = "Terraform"
  }
}