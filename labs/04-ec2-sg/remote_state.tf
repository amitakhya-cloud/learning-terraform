# These data sources let Lab 04 use network and security-group IDs from prior labs.
data "terraform_remote_state" "custom_network" {
  backend = "s3"

  config = {
    bucket = "learn-terraform-amitakhya"
    key    = "02-custom-vpc/terraform.tfstate"
    region = "ap-southeast-2"
  }
}
data "terraform_remote_state" "custom_sg" {
  backend = "s3"

  config = {
    bucket = "learn-terraform-amitakhya"
    key    = "03-custom-sg/terraform.tfstate"
    region = "ap-southeast-2"
  }
}