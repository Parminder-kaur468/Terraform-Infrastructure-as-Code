# Terraform Infrastructure as Code — Step-by-Step Runbook

> The starter configuration is read-only: AWS caller identity discovery only. It does not provision infrastructure. This guide covers safe initialization, validation and planning; adding resources requires a separate reviewed change.

## Contents
1. Workflow
2. Prerequisites
3. Install tools and authenticate
4. Inspect configuration
5. Initialize
6. Format and validate
7. Plan/apply policy
8. State and secrets
9. CI and troubleshooting

## 1. Workflow
Write HCL → format → initialize → validate → plan → peer review → approved apply → verify → monitor. Destroy only disposable resources after approval.

## 2. Prerequisites
Terraform CLI matching repository constraints, AWS CLI v2, Git and a sandbox AWS account with least-privilege IAM. Decide state backend and cost controls before provisioning.

## 3. Install tools and authenticate
Install Terraform using HashiCorp's official OS instructions:
    
    terraform version
    aws --version
    git --version

Prefer IAM Identity Center:
    
    aws configure sso
    aws sso login
    aws sts get-caller-identity

Do not store access keys in files or Git.

## 4. Inspect configuration
    
    git clone https://github.com/Parminder-kaur468/Terraform-Infrastructure-as-Code.git
    cd Terraform-Infrastructure-as-Code
    find . -maxdepth 3 -type f -print | sort
    sed -n '1,240p' main.tf

Review required Terraform/provider versions and AWS region. Confirm the active AWS identity and region are correct.

## 5. Initialize
    
    terraform init

Use terraform init -upgrade only when intentionally updating provider selections. Commit .terraform.lock.hcl for reproducible provider versions.

## 6. Format and validate
    
    terraform fmt -recursive
    terraform validate
    terraform providers
    terraform plan -out=tfplan
    terraform show tfplan

The current starter should only read caller identity and output the account identifier. Inspect the plan yourself. Plan files may contain sensitive values; never publish them.

## 7. Plan/apply policy
For future resources: add one small resource, format, validate, plan, review costs and IAM, obtain approval, apply the saved plan, verify in AWS and record cleanup ownership. Do not use auto-approve in production. Apply only after the exact plan is reviewed:
    
    terraform apply tfplan

The present read-only starter should have no managed resources to create.

## 8. State and secrets
Never commit terraform.tfstate, state backups, plan files or credentials. For team use, configure an encrypted remote backend with access control, versioning/recovery and supported state locking. State can contain secrets even when variables are marked sensitive. Do not manually edit state or force-unlock without diagnosing the active operation.

## 9. CI and troubleshooting
Local checks:
    
    terraform fmt -check -recursive
    terraform init -backend=false
    terraform validate

The repository workflow validates configuration; it does not deploy. For future AWS-enabled CI, prefer short-lived OIDC credentials and least privilege. For errors, check provider constraints/lock file, active identity with aws sts get-caller-identity, region, network access and state-lock ownership. Only run terraform destroy after reviewing terraform plan -destroy and obtaining approval; the current starter creates nothing to destroy.
