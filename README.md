\# CloudGuard – AWS Cloud Security Monitoring and DevSecOps Automation



\## 1. Project Overview



CloudGuard is an AWS cloud security monitoring and DevSecOps project that monitors selected AWS security activities, audits IAM access keys and sends automated email notifications.



It combines AWS services, Python, Terraform, GitHub and Jenkins to implement cloud security monitoring and infrastructure validation.



\## 2. Project Objectives



\- Monitor AWS management activities.

\- Detect EC2 security group rule changes.

\- Send automated security alerts through email.

\- Audit IAM access keys using Python.

\- Manage existing AWS infrastructure using Terraform.

\- Maintain source code using Git and GitHub.

\- Automate Terraform validation and security scanning using Jenkins.



\## 3. Architecture and Workflow



\### Security Monitoring



CloudTrail → EventBridge → AWS Lambda → Amazon SNS → Email Notification



\### IAM Access Key Auditing



Python IAM Auditor → IAM Access Key Checks → Amazon SNS → Email Report



\### DevSecOps Pipeline



GitHub → Jenkins → Terraform Format Check → Terraform Validation → TFLint → Checkov



\## 4. AWS Services Used



| AWS Service | Purpose |

|---|---|

| AWS CloudTrail | Records AWS management activities. |

| Amazon EventBridge | Detects selected EC2 security group changes. |

| AWS Lambda | Processes security events and performs IAM auditing. |

| Amazon SNS | Sends security notifications through email. |

| Amazon S3 | Stores CloudTrail audit logs. |

| AWS IAM | Manages permissions for AWS resources and Lambda functions. |

| Amazon EC2 | Provides security groups for monitoring and testing. |



\## 5. Security Monitoring



CloudTrail records AWS management events. EventBridge monitors selected EC2 security group API activities, including rule creation, modification and removal.



When a matching event occurs, EventBridge invokes the CloudGuard Audit Notifier Lambda function. Lambda processes the event and publishes a notification to Amazon SNS.



The subscribed email address receives the security alert.



\## 6. IAM Access Key Auditing



CloudGuard includes a Python-based Lambda function for IAM access key auditing.



It checks:



\- Inactive access keys.

\- Active access keys older than 90 days.

\- Active access keys that have never been used.



The function generates an audit report and sends it through Amazon SNS.



\## 7. Infrastructure as Code – Terraform



Terraform is used to manage and track selected existing AWS infrastructure.



The configuration includes:



\- AWS account information.

\- Existing S3 audit log bucket.

\- CloudGuard Lambda functions.

\- SNS notification topic.

\- EventBridge security monitoring rule.

\- EventBridge Lambda target.



Terraform formatting, initialization, validation and planning have been successfully tested.



The final Terraform plan confirmed that the configuration matches the tracked AWS infrastructure without requiring changes.



\## 8. DevSecOps Tools



| Tool | Purpose |

|---|---|

| Terraform | Infrastructure as Code. |

| Git | Version control. |

| GitHub | Source code hosting. |

| Jenkins | Automates the CI pipeline. |

| TFLint | Checks Terraform configuration. |

| Checkov | Performs infrastructure security scanning. |



\## 9. Jenkins CI Pipeline



A Jenkins pipeline is integrated with the CloudGuard GitHub repository.



The pipeline performs:



1\. Source code verification.

2\. Terraform formatting check.

3\. Terraform initialization.

4\. Terraform validation.

5\. TFLint initialization.

6\. TFLint code analysis.

7\. Checkov security scanning.



\### Security Scan Results



\- Passed checks: 1

\- Failed checks: 0

\- Skipped checks: 0



The Jenkins pipeline completed successfully.



\## 10. Testing and Results



The following functionalities have been implemented and tested:



\- AWS account connectivity through Terraform.

\- CloudTrail management event recording.

\- EventBridge detection of EC2 security group changes.

\- Lambda execution.

\- SNS email notification delivery.

\- IAM access key auditing.

\- Terraform resource tracking and validation.

\- GitHub source code integration.

\- Successful Jenkins CI pipeline execution.

\- TFLint and Checkov validation.



\## 11. Conclusion



CloudGuard demonstrates AWS cloud security monitoring, automated email notifications, IAM access key auditing and DevSecOps practices.



The project combines AWS services with Terraform, GitHub and Jenkins to provide security monitoring and automated infrastructure validation.



\---



\*\*Project:\*\* CloudGuard  

\*\*Domain:\*\* AWS Cloud Security and DevSecOps  

\*\*Repository:\*\* https://github.com/najiya-327/CloudGuard

Automatic Jenkins trigger testing.
