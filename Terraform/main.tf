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

# AWS account information
data "aws_caller_identity" "current" {}

# Existing S3 audit log bucket
data "aws_s3_bucket" "audit_logs" {
  bucket = "cloudsentinel-audit-logs-942342946402"
}

# Existing Lambda functions
data "aws_lambda_function" "audit_notifier" {
  function_name = "CloudGuard-Audit-Notifier"
}

data "aws_lambda_function" "iam_auditor" {
  function_name = "CloudGuard-IAM-Auditor"
}

# Existing SNS notification topic
data "aws_sns_topic" "security_alerts" {
  name = "CloudGuard-Security-Alerts"
}

# Existing EventBridge rule for EC2 security group monitoring
resource "aws_cloudwatch_event_rule" "security_group_monitor" {
  name           = "CloudGuard-EC2-SecurityGroup-Monitor"
  description    = "Detect EC2 security group changes and trigger security alerts."
  event_bus_name = "default"
  state          = "ENABLED"

  event_pattern = jsonencode({
    source        = ["aws.ec2"]
    "detail-type" = ["AWS API Call via CloudTrail"]

    detail = {
      eventSource = ["ec2.amazonaws.com"]
      eventName = [
        "AuthorizeSecurityGroupIngress",
        "AuthorizeSecurityGroupEgress",
        "RevokeSecurityGroupIngress",
        "RevokeSecurityGroupEgress"
      ]
    }
  })

  tags = {
    Project     = "CloudGuard"
    Environment = "Development"
    Purpose     = "EC2-Security-Monitoring"
  }
}

# Existing Lambda target for the EventBridge rule
resource "aws_cloudwatch_event_target" "security_group_monitor" {
  rule           = aws_cloudwatch_event_rule.security_group_monitor.name
  event_bus_name = "default"
  target_id      = "Idcc641f76-6972-4ef2-893f-d982c94ec485"
  arn            = data.aws_lambda_function.audit_notifier.arn
  role_arn       = "arn:aws:iam::942342946402:role/EventBridge-Rules-PowerUser-ap-southeast-2"
}

# Outputs
output "aws_account_id" {
  description = "AWS account ID connected to CloudGuard."
  value       = data.aws_caller_identity.current.account_id
}

output "audit_bucket_arn" {
  description = "CloudTrail audit log bucket ARN."
  value       = data.aws_s3_bucket.audit_logs.arn
}

output "audit_notifier_arn" {
  description = "CloudGuard notification Lambda ARN."
  value       = data.aws_lambda_function.audit_notifier.arn
}

output "iam_auditor_arn" {
  description = "CloudGuard IAM auditor Lambda ARN."
  value       = data.aws_lambda_function.iam_auditor.arn
}

output "sns_topic_arn" {
  description = "CloudGuard security alerts SNS topic ARN."
  value       = data.aws_sns_topic.security_alerts.arn
}
this_is_an_intentional_test_error