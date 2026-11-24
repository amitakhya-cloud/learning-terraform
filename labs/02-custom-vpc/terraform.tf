terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">=1.2"

  backend "s3" {
    bucket       = "learn-terraform-amitakhya"
    key          = "02-custom-vpc/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
provider "aws" {
  region = "ap-southeast-2"
}