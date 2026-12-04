terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region  = "ap-southeast-2"
  profile = "cloudguard"
}

data "aws_caller_identity" "current" {}

output "aws_account_id" {
  description = "AWS account ID connected to the CloudGuard project."
  value       = data.aws_caller_identity.current.account_id
}