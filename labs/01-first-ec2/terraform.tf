terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.23"
    }
  }
  required_version = ">=1.2"
  backend "s3" {
    bucket       = "learn-terraform-amitakhya"
    key          = "s3/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
