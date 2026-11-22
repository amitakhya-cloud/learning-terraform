# Lab 03 - Custom Security Group

## Objective
Create a Security Group inside an existing VPC by reading outputs from another Terraform configuration using terraform_remote_state.

## Concepts Learned
- outputs.tf
- terraform_remote_state
- S3 backend
- Security Groups

## Resources Created
- aws_security_group

## Dependencies
- Lab 02 (Custom VPC)

## Verification
- Confirm the Security Group is attached to the custom VPC in the AWS Console.
