resource "aws_vpc" "custom_vpc" {
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_support   = true #Required for hostnames to resolve 
  enable_dns_hostnames = true # Required to assign public/private DNS hostname
  tags = {
    Name = "terraform-vpc"
  }
}