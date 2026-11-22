# Lab 05 - Terraform Variables

## Objective

Learn how to use Terraform input variables to make infrastructure configurations reusable and easier to maintain.

## Concepts Learned

- Declared input variables using `variable` blocks.
- Used variable types (`string`, `bool`).
- Added descriptions and default values to variables.
- Replaced hardcoded values with `var.<variable_name>`.
- Understood the difference between:
  - **Input variables** (values supplied by the user)
  - **Derived values** (retrieved using `terraform_remote_state`)
- Successfully deployed an EC2 instance using variables.
- Verified the deployment by SSHing into the EC2 instance.

## Resources Used

- Existing VPC from Lab 02
- Existing Security Group from Lab 03

## Outputs

- EC2 Instance ID
- EC2 Public IP
- EC2 Public DNS

## Verification

- Terraform Validate
- Terraform Apply
- SSH connection to EC2 successful