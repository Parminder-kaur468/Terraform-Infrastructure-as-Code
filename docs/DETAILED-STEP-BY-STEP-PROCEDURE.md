# Detailed Step-by-Step Procedure: Terraform Infrastructure as Code

> The current starter is read-only: it queries AWS caller identity and outputs the account ID. It does not provision resources. This procedure validates the configuration safely.

## 1. Understand the workflow
Write HCL → format → initialize → validate → plan → review → approved apply → verify → maintain state.

## 2. Install tools and authenticate
    
    terraform version
    aws --version
    git --version

Prefer IAM Identity Center:
    
    aws configure sso
    aws sso login
    aws sts get-caller-identity

Confirm the account and role are your intended sandbox identity.

## 3. Clone and inspect
    
    git clone https://github.com/Parminder-kaur468/Terraform-Infrastructure-as-Code.git
    cd Terraform-Infrastructure-as-Code
    find . -maxdepth 3 -type f -print | sort
    sed -n '1,240p' main.tf
    cat .gitignore

Review Terraform/provider version constraints and AWS region.

## 4. Initialize
    
    terraform init
    terraform providers

Initialization downloads providers. Commit .terraform.lock.hcl for reproducibility; do not commit the .terraform directory.

## 5. Format and validate
    
    terraform fmt -recursive
    terraform fmt -check -recursive
    terraform validate

Fix all validation errors before planning.

## 6. Generate and review a plan
    
    terraform plan -out=tfplan
    terraform show tfplan

The current starter should only read caller identity and output the account identifier. Stop if any managed resources are unexpectedly proposed. Plan files can contain sensitive values; never publish them.

## 7. Apply policy
The read-only starter normally does not need apply to create infrastructure. If applying this read-only configuration:
    
    terraform apply tfplan
    terraform output

For future resources, obtain peer review, assess cost/IAM scope and apply only the exact reviewed plan. Do not use auto-approve in production.

## 8. Protect state and secrets
Never commit terraform.tfstate, backups, plan files, credentials or .terraform/. State can contain secrets even when variables are marked sensitive. For team use, configure an encrypted remote backend with access control, versioning/recovery and supported locking before multiple users share the configuration.

## 9. Commit a documentation change
    
    git status --short
    git diff --check
    git switch -c docs/terraform-procedure
    git add README.md docs
    git commit -m "docs: improve Terraform implementation guide"

Review staged changes before pushing.

## 10. Troubleshoot and clean up
    
    aws sts get-caller-identity
    terraform providers
    terraform init
    terraform validate

The current starter creates no managed resources to destroy. If resources are added later, inspect terraform plan -destroy and obtain approval before terraform destroy. Never manually edit state or force-unlock without diagnosing the active operation.
