# Learning Terraform

A hands-on Terraform learning repository for provisioning AWS resources and practicing GitHub Actions. The examples build from a single EC2 instance to a reusable network, security group, and web server setup.

## Objective

Build a small AWS environment with Terraform, learn how Terraform plans and tracks infrastructure changes, and connect infrastructure provisioning to configuration management and CI/CD. The hands-on project creates a VPC and public subnet, manages access with a security group, launches an EC2 instance, and uses Ansible to install and serve a simple Nginx page. GitHub Actions runs Terraform checks and provides a deliberate manual deployment path.

The goal is to understand each stage and its trade-offs, including remote state, dependency sharing, least-privilege access, and recovery when state writing fails.

## Project status and next steps

The core end-to-end exercise has been completed: Terraform provisioned the AWS network, security group, and Ubuntu EC2 instance; Ansible configured Nginx; and HTTP responses were checked on the Ubuntu host and a separate Amazon Linux practice host. The repository also contains smaller labs for variables, locals, data sources, modules, and functions.

Next, the project can be made more production-like by composing the reusable module exercises into the end-to-end deployment, separating plan from apply with a reviewed plan artifact and protected environment approval, using GitHub OIDC instead of long-lived AWS access keys, and adding a clear cleanup path. These are planned improvements, not claims about the current workflow.

## What this repository practices

| Lab | Main idea | What it demonstrates |
| --- | --- | --- |
| `labs/01-first-ec2` | First AWS instance | Terraform provider setup and an EC2 resource |
| `labs/02-custom-vpc` | Custom network | VPC, public subnet, internet gateway, route table, route association, outputs, and remote S3 state |
| `labs/03-custom-sg` | Security group | SSH restricted to a supplied public IPv4 CIDR, HTTP access for the web example, and outputs |
| `labs/04-ec2-sg` | EC2 in the custom network | Reading VPC and security group outputs from other labs with `terraform_remote_state` |
| `labs/05-variables` | Input variables | Parameterizing configuration and supplying values |
| `labs/06-locals` | Local values | Naming and reusing expressions within a module |
| `labs/07-data-sources` | Data sources | Looking up existing provider-managed information |
| `labs/08-modules` | Modules | Reusing configuration through module inputs and outputs |
| `labs/09-functions` | Terraform functions | Small examples of built-in expression functions |

The numbered directories are separate exercises. Read each lab's own README and `terraform.tf` before running it: some labs use remote state and some create billable AWS resources.

## Network-to-web-server flow

```text
02-custom-vpc (VPC and public subnet)
        │ outputs: vpc_id, public_subnet_id
        ▼
03-custom-sg (SSH and HTTP security group)
        │ output: security group ID
        ▼
04-ec2-sg (EC2 instance in that subnet and security group)
        │
        ▼
Ansible configures Nginx on the instance
```

The labs have separate Terraform state keys. `terraform_remote_state` reads outputs from another lab's state; it does not combine those states into one. Create or recover prerequisites in dependency order before applying a dependent lab.

## Prerequisites

- Terraform CLI version allowed by the lab's `required_version` and AWS provider constraints.
- AWS credentials with only the permissions needed for the selected exercise.
- Access to the configured S3 bucket in `ap-southeast-2` for remote state and S3 lock files.
- An AWS key pair for the EC2 example.
- Your current public IPv4 address in CIDR notation (for example `203.0.113.10/32`) when configuring SSH access. Use your own value; do not commit it as a real personal address.

Never commit AWS keys, private SSH keys, Terraform state, or unencrypted secret values. GitHub Actions reads AWS credentials from repository or environment secrets. The Terraform variable for the SSH CIDR is ordinary configuration, not a secret, but still should be scoped narrowly.

## Local workflow

Run commands from the selected lab directory, for example:

```sh
cd labs/02-custom-vpc
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

`plan` previews the proposed changes. `apply` performs them and updates that lab's state. Review the plan before applying. To clean up a lab, use `terraform destroy` from that lab directory only after checking which resources it manages and what depends on them.

For the security group lab, provide its variable at plan/apply time rather than hard-coding an address:

```sh
terraform -chdir=labs/03-custom-sg plan -var='ssh_allowed_cidr=203.0.113.10/32'
```

Replace the example address with your current public IPv4 address. Do not include trailing whitespace.

## GitHub Actions

- `.github/workflows/terraform.yml` runs repository checks on configured pushes and pull requests. It formats, initializes/plans the configured lab, and validates the module lab. A plan is a preview; it is not an apply.
- `.github/workflows/deploy-lab.yml` is manually started with `workflow_dispatch`. It selects a lab, initializes it, creates a plan, then applies that plan. Its branch guard requires running from `main`; merge the workflow change before launching it. For the security group lab, enter the SSH CIDR input.
- `.github/workflows/recover-lab-02.yml` is a manual state-recovery exercise. It imports already-existing Lab 02 AWS resources into the matching remote state, then plans to compare state with configuration. Importing records existing objects in state; it does not create them.

The apply and recovery workflows share Terraform state with local runs. Do not run conflicting operations against the same state at the same time. The workflows use concurrency groups to serialize their own matching jobs; that does not serialize a local terminal run.

## State recovery lesson

Terraform state maps configuration addresses to real infrastructure. If AWS creates resources but Terraform cannot save state to S3, do not rerun `apply` blindly: that can create duplicate or conflicting resources. Check whether the resources exist, resolve backend permissions, and import existing resources into the correct state before planning again. `terraform plan` should then confirm whether configuration and infrastructure match.

The recovery workflow in this repository was used after a state-save permission failure. It imported the existing VPC, subnet, internet gateway, route table, default route, and subnet association; its follow-up plan reported no changes. This is an example of importing existing infrastructure, not a general replacement for a backup or a recovery plan.

## Useful review commands

```sh
terraform fmt -check -recursive
terraform -chdir=labs/02-custom-vpc init -input=false
terraform -chdir=labs/02-custom-vpc validate
terraform -chdir=labs/02-custom-vpc plan -input=false
```

Use `terraform show` to inspect a saved plan or local state snapshot, and `terraform state list` to see addresses tracked by the selected state. State can contain sensitive values: do not publish it or attach it to issues.

## Learning notes

- `.tf` files in one directory are loaded together as one root module; filenames help organize code but do not define execution order.
- `resource` blocks manage objects. `data` blocks read existing information. `variable` blocks declare inputs. `output` blocks expose results.
- Terraform is declarative: describe the desired state, then let plan/apply compare it with the current state.
- Remote state stores state centrally. S3 lock files prevent concurrent writers when permissions and backend configuration are correct.
- A security group controls network traffic. Restrict SSH (port 22) to a trusted source CIDR; HTTP (port 80) can be public for a deliberately public web demo.
- GitHub Actions triggers are separate from Terraform itself: push/PR workflows validate; a manual workflow can deploy when deliberately started.
