data "terraform_remote_state" "custom_network" {
  backend = "s3"

  config = {
    bucket = "learn-terraform-amit"
    key    = "02-custom-vpc/terraform.tfstate"
    region = "ap-southeast-2"
  }
}