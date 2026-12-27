terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "aws_region" {
  description = "AWS region for the optional lab deployment."
  type        = string
  default     = "ca-central-1"
}

provider "aws" {
  region = var.aws_region
}

# Read-only starter: discovers the caller identity and creates no resources.
data "aws_caller_identity" "current" {}

output "account_id" {
  description = "Account ID associated with the configured credentials."
  value       = data.aws_caller_identity.current.account_id
}