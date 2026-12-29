# Lab 08: Reusable security-group module

This lab practices packaging repeated Terraform configuration in a child module. The root module calls the local `modules/security-group` module once for every environment name in the `environments` input set.

## What happens

1. `remote_state.tf` reads the VPC ID output from Lab 02's S3-backed state.
2. `variables.tf` declares `environments`, a set of environment names supplied by the user.
3. `main.tf` calls the child module with `for_each = var.environments`. Each call receives the same VPC ID plus an environment-specific name, such as `learning-terraform-dev-sg`.
4. `modules/security-group` declares the inputs it needs, creates one security group, applies consistent tags, and exposes its ID and name as outputs.
5. Root `outputs.tf` collects the child-module outputs into maps keyed by environment.

For example, with `dev` and `staging`, Terraform creates module instances addressed as `module.security_groups["dev"]` and `module.security_groups["staging"]`. The stable environment keys make the resources easy to identify in state and outputs.

The child module currently creates the security-group resource and tags; it does not declare ingress rules. Review and add any required network rules deliberately before using a group for a workload. This lab does not create an EC2 instance.

## Why use a module?

A module groups related configuration behind a small input/output interface. If several environments need the same kind of security group, the root module can reuse the child module rather than copy and maintain the resource block several times. The child module can also be reused from other root configurations later.

- **Root module:** `labs/08-modules`, the directory where Terraform is initialized and applied.
- **Child module:** `labs/08-modules/modules/security-group`, the reusable implementation.
- **Inputs:** VPC ID, security-group name, environment name.
- **Outputs:** security-group ID and name.

## Before running

Lab 02 must already exist, and its remote state must contain the `vpc_id` output. AWS credentials need access to that state and permission to manage security groups in the target VPC. This lab uses a separate S3 state key: `08-modules/terraform.tfstate`.

Supply the required environment set, for example in an uncommitted `terraform.tfvars` file:

```hcl
environments = ["dev", "staging"]
```

Terraform converts the list to the declared `set(string)` type. The set must contain unique values; order is not significant. Do not add AWS access keys or other secrets to this file.

## Run the lab

From the repository root:

```sh
terraform -chdir=labs/08-modules init
terraform -chdir=labs/08-modules fmt -check
terraform -chdir=labs/08-modules validate
terraform -chdir=labs/08-modules plan
terraform -chdir=labs/08-modules apply
```

Review the plan before applying. Inspect the output maps to see each environment and its security-group ID/name. To remove only the resources tracked by this lab's state, review the target and run:

```sh
terraform -chdir=labs/08-modules destroy
```

## Files

| File | Purpose |
| --- | --- |
| `terraform.tf` | Terraform/provider requirements and this lab's S3 backend |
| `variables.tf` | Root input set containing environment names |
| `remote_state.tf` | Reads Lab 02's VPC ID output |
| `main.tf` | Calls the child module once per environment using `for_each` |
| `outputs.tf` | Returns ID and name maps keyed by environment |
| `modules/security-group/variables.tf` | Child-module input interface |
| `modules/security-group/main.tf` | Creates and tags the security group |
| `modules/security-group/outputs.tf` | Exposes the created security group's ID and name |
| `.terraform.lock.hcl` | Locks the selected AWS provider version and checksums |
