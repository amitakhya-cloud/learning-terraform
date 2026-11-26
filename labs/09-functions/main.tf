# output "a_uppercase_name" {
#   value = upper("learning-terraform")
# }

# output "b_lowercase_name" {
#   value = lower("LEARNING-TERRAFORM")
# }

# output "c_name_length" {
#   value = length("learning-terraform")
# }
# output "joined_name" {
#   value = join("-", ["dev", "aws", "terraform"])
# }

# output "split_name" {
#   value = split("-", "dev-aws-terraform")
# }

# locals {
#   instance_types = {
#     dev  = "t3.micro"
#     test = "t3.small"
#     prod = "t3.large"
#   }
# }

# output "production_instance_type" {
#   value = lookup(local.instance_types, "prod")
# }

# output "development_instance_type" {
#   value = lookup(local.instance_types, "dev")
# }

# output "unknown_instance_type" {
#   value = lookup(local.instance_types, "staging", "t3.nano")
# }

output "prod_environment_exists" {
  value = contains(["dev", "test", "prod"], "prod")
}

output "staging_environment_exists" {
  value = contains(["dev", "test", "prod"], "staging")
}
