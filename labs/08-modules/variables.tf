# variable "environment" {
#   description = "Deployment environment"
#   type        = string
#   default     = "dev"
# }

# variable "security_group_name" {
#   description = "Name of the application security group"
#   type        = string
#   default     = "learning-terraform-dev-sg"
# }
variable "environments" {
  description = "List of environments for which security groups will be created"
  type        = set(string)
}