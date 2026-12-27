# Terraform Infrastructure as Code — AWS Provisioning Workflow

> **Project status:** Starter Terraform configuration and documentation are committed. The current configuration uses a read-only AWS identity data source and creates no cloud resources.

## Table of Contents
- [Project Overview](#project-overview)
- [Architecture Overview](#architecture-overview)
- [Prerequisites](#prerequisites)
- [Terraform Installation and AWS Authentication](#terraform-installation-and-aws-authentication)
- [Project Configuration](#project-configuration)
- [Formatting and Validation](#formatting-and-validation)
- [Plan and Change Review](#plan-and-change-review)
- [State Management](#state-management)
- [Resource Deployment Workflow](#resource-deployment-workflow)
- [Security Best Practices](#security-best-practices)
- [Troubleshooting](#troubleshooting)
- [Cleanup](#cleanup)
- [Repository Contents](#repository-contents)
- [Project Status](#project-status)
- [Contributing](#contributing)

## Project Overview
Demonstrate a controlled Infrastructure as Code workflow using Terraform and AWS: provider configuration, variables, validation, planning, review, state protection, and lifecycle management.

## Architecture Overview
~~~mermaid
flowchart TD
 DEV[Engineer] --> GIT[Git Repository]
 GIT --> TF[Terraform Configuration]
 TF --> INIT[terraform init]
 INIT --> VALID[fmt and validate]
 VALID --> PLAN[terraform plan]
 PLAN --> REVIEW[Human Review]
 REVIEW --> APPLY[Optional Lab Apply]
 APPLY --> AWS[AWS Resources - Future Extension]
 TF --> STATE[Protected State]
~~~
The committed main.tf is intentionally read-only. See [diagram source](docs/architecture-diagram.mmd).

## Prerequisites
Terraform CLI, Git, AWS account and least-privilege identity for provider access, approved credential method, disposable lab account/region, and budget guardrails.

## Terraform Installation and AWS Authentication
Install Terraform using official HashiCorp instructions. Configure AWS authentication outside the repository using SSO or temporary credentials where possible.

~~~bash
terraform version
aws sts get-caller-identity
~~~

Never put access keys in Terraform files, variable files, shell scripts, or Git.

## Project Configuration
~~~bash
git clone https://github.com/Parminder-kaur468/Terraform-Infrastructure-as-Code.git
cd Terraform-Infrastructure-as-Code
ls -la
~~~
Review main.tf and provider/region settings. Verify the active account and region before future resource changes.

## Formatting and Validation
~~~bash
terraform fmt -check -recursive
terraform init
terraform validate
terraform plan
~~~
Inspect the complete plan and ensure it targets the intended account/workspace.

## Plan and Change Review
Require peer review of code and plan output. Use separate accounts/workspaces for environments and explicit approval before apply. Avoid automatically applying unreviewed pull-request plans.

## State Management
State may contain secrets and infrastructure metadata. Use encrypted remote state, access controls, versioning, and locking. Never commit state, backup state, saved plan files, or secret variable files.

## Resource Deployment Workflow
The current configuration creates no resources. For a future extension: define a narrowly scoped resource, add secure variables/outputs, format/init/validate/plan, review permissions and cost, apply only to a disposable lab after approval, verify, and test teardown.

## Security Best Practices
Use least-privilege IAM, temporary credentials, pinned provider versions, protected remote state, code/plan review, encrypted storage, secret managers, and environment separation.

## Troubleshooting
| Symptom | Checks |
|---|---|
| Provider init fails | Network/proxy, version constraints, lock file |
| AWS auth error | Active profile/SSO session, caller identity, permissions |
| Validation error | HCL syntax, variables, provider schema |
| Unexpected plan | State/workspace, provider version, drift, variables |
| State lock error | Active operation and lock owner; do not force-unlock blindly |

## Cleanup
For future resources, review terraform plan -destroy and confirm account/workspace. The current read-only configuration has no managed resources to destroy.

## Repository Contents
- [Implementation guide](docs/implementation-guide.md)
- [Architecture diagram](docs/architecture-diagram.mmd)
- [Portfolio page](docs/index.html)
- [Terraform configuration](main.tf)

## Project Status
The committed configuration reads AWS caller identity and outputs the account ID. It does not provision VPC, EC2, S3, or other resources.

## Contributing
Use feature branches and pull requests. Include formatted, validated configuration and sanitized plan summaries. Never commit state or credentials.
