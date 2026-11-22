# Lab 04 - Custom EC2

## Objective
Launch an EC2 instance using security group created in Lab 3 and in subnet created in Lab 2. Allow SSH access and test SSH access successful. Create the resources inside an existing VPC by reading outputs from another Terraform configuration using terraform_remote_state.

## Concepts Learned
- outputs.tf
- terraform_remote_state
- S3 backend
- Security Groups
- Subnet IDs
- Writing EC2 DNS and Public IP to output
- SG IDs as array of strings
- Specify key name already uploaded to AWS

## Resources Created
- aws_instance

## Dependencies
- Lab 02 (Custom VPC)
- Lab 03 (Custom SG)

## Verification
- Confirm the SSH access from local laptop
