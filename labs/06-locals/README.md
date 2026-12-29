# Lab 06: Local values

This lab uses Terraform `locals` to define values once and reuse them when configuring an EC2 instance. It builds on the custom VPC and security group from Labs 02 and 03.

## What this lab demonstrates

- `locals.tf` defines `project_name`, `environment`, and `owner` once.
- `common_tags` builds a reusable map from those local values and adds `ManagedBy = "Terraform"`.
- `main.tf` uses `merge()` to combine the common tags with a resource-specific `Name` tag.
- The instance configuration still receives deployment choices such as AMI, instance type, region, key name, and public-IP setting through input variables in `variables.tf`.
- `remote_state.tf` reads the subnet and security-group IDs from the independent Lab 02 and Lab 03 S3 state files.

A local value is an expression defined inside the Terraform module. Use a variable when a value should be supplied from outside the module; use a local when a value is derived or shared internally. Locals are not a separate state and do not create AWS resources by themselves.

## Before running

This lab depends on the VPC and security group from Labs 02 and 03 being present in AWS and represented in their configured remote states. The AWS credentials also need access to those state objects and permission to manage the instance.

Supply values for all required inputs. For local learning, a `terraform.tfvars` file can contain values like these; keep machine-specific values out of Git when appropriate:

```hcl
instance_type               = "t3.micro"
region                      = "ap-southeast-2"
key_name                    = "your-aws-key-pair-name"
ami_id                      = "your-compatible-ami-id"
associate_public_ip_address = true
```

Choose an AMI that is available in the selected region and is compatible with the instance and your Ansible setup. Do not put AWS access keys or private SSH key contents in this file.

## Run the lab

Run these commands from the repository root:

```sh
terraform -chdir=labs/06-locals init
terraform -chdir=labs/06-locals fmt -check
terraform -chdir=labs/06-locals validate
terraform -chdir=labs/06-locals plan
terraform -chdir=labs/06-locals apply
```

Review the plan before applying. The backend stores this lab's state separately at `06-locals/terraform.tfstate` in the configured S3 bucket. To remove the instance created by this lab, review the target and run `terraform -chdir=labs/06-locals destroy`.

## Files

| File | Purpose |
| --- | --- |
| `terraform.tf` | Required Terraform and AWS provider versions, S3 backend, and provider region |
| `variables.tf` | Values supplied when configuring the instance |
| `locals.tf` | Shared project/environment/owner values and their common tag map |
| `remote_state.tf` | Reads the VPC subnet and security-group outputs from prior labs |
| `main.tf` | Creates the EC2 instance and merges common and resource-specific tags |
| `outputs.tf` | Prints the instance ID, public IP, and public DNS after apply |
| `.terraform.lock.hcl` | Records the selected provider version and checksums |
