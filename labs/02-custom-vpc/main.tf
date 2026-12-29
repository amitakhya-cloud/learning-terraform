# Lab 02 starts the custom network used by the later security-group and EC2 labs.
# The VPC CIDR is the address range Terraform will allocate private addresses from.
resource "aws_vpc" "custom_vpc" {
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_support   = true #Required for hostnames to resolve 
  enable_dns_hostnames = true # Required to assign public/private DNS hostname
  tags = {
    Name = "terraform-vpc"
  }
}