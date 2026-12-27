# Terraform Infrastructure as Code — Implementation Guide

## Objective
Learn a controlled Infrastructure as Code workflow: configuration, providers, variables, validation, plans, state management, review and teardown.

## Requirements
- Terraform CLI.
- AWS account and least-privilege credentials only for the optional cloud lab.
- Git and a remote repository.
- Disposable test environment and budget guardrails.

## Implementation sequence
1. Install Terraform and verify the version.
2. Review example configuration and provider version constraints.
3. Configure credentials outside the repository using an approved method.
4. Run terraform fmt -check and terraform validate.
5. Run terraform init to install providers.
6. Generate terraform plan and inspect every proposed change.
7. Apply only to a disposable lab after explicit review.
8. Record outputs without exposing secrets.
9. Configure remote state and locking before team use; protect state as sensitive data.
10. Test controlled destroy and verify lab resources are removed.

## Core commands
- terraform version
- terraform fmt -recursive
- terraform init
- terraform validate
- terraform plan
- terraform apply
- terraform destroy

Never run apply or destroy without reviewing the plan and confirming the target workspace/account.

## State and security
Terraform state may contain sensitive values. Never commit state files, plan files, credentials or secret variable files. Use encrypted remote state, access controls, locking and versioning.

## Scope
The example configuration is intentionally minimal and creates no resources until a user explicitly runs Terraform. No cloud deployment is claimed.