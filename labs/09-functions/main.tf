# # output "a_uppercase_name" {
# #   value = upper("learning-terraform")
# # }

# # output "b_lowercase_name" {
# #   value = lower("LEARNING-TERRAFORM")
# # }

# # output "c_name_length" {
# #   value = length("learning-terraform")
# # }
# # output "joined_name" {
# #   value = join("-", ["dev", "aws", "terraform"])
# # }

# # output "split_name" {
# #   value = split("-", "dev-aws-terraform")
# # }
# variable "environment" {
#   type    = string
#   default = "staging"
# }

# locals {
#   instance_types = {
#     dev  = "t3.micro"
#     test = "t3.small"
#     prod = "t3.large"
#   }
#   #   environment = "prod"
# }

# # output "production_instance_type" {
# #   value = lookup(local.instance_types, "prod")
# # }

# # output "development_instance_type" {
# #   value = lookup(local.instance_types, "dev")
# # }

# # output "unknown_instance_type" {
# #   value = lookup(local.instance_types, "staging", "t3.nano")
# # }

# # output "prod_environment_exists" {
# #   value = contains(["dev", "test", "prod"], "prod")
# # }

# # output "staging_environment_exists" {
# #   value = contains(["dev", "test", "prod"], "staging")
# # }

# # output "selected_instance_type" {
# #   value = lookup(local.instance_types, var.environment, "t3.micro")
# # }

# # output "preferred_environment" {
# #   value = coalesce("nothing_to", "see_here", "production", "development")
# # }
# # output "coalesce_test_1" {
# #   value = coalesce("", null, "test", "production")
# # }

# # output "coalesce_test_2" {
# #   value = coalesce("", "", "production")
# # }

# # output "coalesce_test_3" {
# #   value = coalesce("2", "")
# # }
# # locals {
# #   application_config = {
# #     name = "myapp"
# #     # port = 80
# #   }
# # }

# # # output "application_port" {
# # #   value = try(local.application_config.port, 8080)
# # # }
# # output "port_exists" {
# #   value = can(local.application_config.port)
# # }
# locals {
#   environments = ["dev", "test", "prod"]

#   #   uppercase_environments = [
#   #     for env in local.environments : upper(env)
#   #   ]
#   production_environments = [
#     for env in local.environments : upper(env)
#     if env == "prod"
#   ]
# }

# # output "uppercase_environments" {
# #   value = local.uppercase_environments
# # }

# output "production_environments" {
#   value = local.production_environments
# }


locals {
  instance_types = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.large"
  }
}
#   environment_instance_types = {
#     for environment, instance_type in local.instance_types :
#     environment => upper(instance_type)
#   }
# }

# output "environment_instance_types" {
#   value = local.environment_instance_types
# }
# output "production_instance_type" {
#   #   value = {
#   #     for environment, instance_type in local.instance_types :
#   #     environment => instance_type
#   #     if environment == "prod"
#   #   }
#   value = lookup(local.instance_types, "prod")
# }
locals {
  instance_type_list = {
    for environment, instance_type in local.instance_types :
    environment => instance_type
    if environment == "prod"
  }
}
output "instance_type_list" {
  value = local.instance_type_list
}
