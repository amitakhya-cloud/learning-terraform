variable "vpc_id" {
  description = "ID of the VPC where the security group will be created"
  type        = string
}

variable "security_group_name" {
  description = "Name of the security group"
  type        = string
}

variable "environment" {
  description = "Environment associated with this security group"
  type        = string
}
