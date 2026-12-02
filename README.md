\# CloudGuard – AWS Cloud Security Monitoring and DevSecOps Automation Platform



\## 1. Project Overview



CloudGuard is an AWS cloud security monitoring and DevSecOps automation project designed to monitor important AWS activities, identify potential security issues, and send automated email notifications.



The project combines AWS native services, Python, Terraform, GitHub, and DevOps security tools to build a more secure and automated cloud environment.



\## 2. Project Objectives



\- Monitor important AWS management activities.

\- Detect changes to EC2 security group rules.

\- Send automated security alerts through email.

\- Audit IAM user access keys using Python.

\- Manage infrastructure configuration using Terraform.

\- Maintain project code using Git and GitHub.

\- Introduce automated infrastructure validation and security scanning.

\- Build a CI/CD workflow using Jenkins.



\## 3. Architecture and Workflow



The main security monitoring workflow is:



CloudTrail → EventBridge → AWS Lambda → Amazon SNS → Email Notification



Additional IAM auditing workflow:



Python IAM Auditor → IAM Access Key Checks → Amazon SNS → Email Report



Planned DevSecOps workflow:



GitHub → Jenkins → Terraform Validation → TFLint → Checkov → Terraform Plan → Manual Approval



\## 4. AWS Services Used



| AWS Service | Purpose |

|---|---|

| AWS CloudTrail | Records AWS management activities. |

| Amazon EventBridge | Detects selected EC2 security group changes. |

| AWS Lambda | Processes security events and performs automated auditing. |

| Amazon SNS | Sends security notifications through email. |

| Amazon S3 | Stores CloudTrail audit logs. |

| AWS IAM | Manages permissions for Lambda and auditing operations. |

| Amazon EC2 Security Groups | Provides a controlled environment for testing security rule changes. |



\## 5. Security Monitoring Implementation



CloudTrail records AWS management events. EventBridge monitors selected EC2 API activities related to security group rule creation, modification, and removal.



When a matching event is detected, EventBridge invokes the CloudGuard Lambda function. Lambda processes the event and publishes a notification to the SNS topic. The subscribed email address receives the security alert.



\## 6. IAM Access Key Auditing



A separate Python-based Lambda function performs IAM access key auditing.



The auditing process checks:



\- Inactive access keys.

\- Active access keys older than 90 days.

\- Active access keys that have never been used.



The function generates an audit report and sends the result through Amazon SNS.



\## 7. Infrastructure as Code



Terraform is used to introduce infrastructure as code into the project.



The initial Terraform configuration establishes an AWS provider connection and retrieves the current AWS account identity.



Further infrastructure management will be developed carefully to avoid creating duplicate resources or changing existing AWS configurations unexpectedly.



\## 8. DevSecOps Tools



The project is being extended with the following tools:



| Tool | Purpose |

|---|---|

| Terraform | Infrastructure as Code. |

| Git | Version control. |

| GitHub | Source code hosting and collaboration. |

| TFLint | Terraform configuration linting. |

| Checkov | Infrastructure as Code security scanning. |

| Jenkins | CI/CD pipeline automation. |



\## 9. Testing and Results



The following functionality has been tested:



\- Successful AWS account connection through Terraform.

\- CloudTrail management event recording.

\- EventBridge detection of EC2 security group changes.

\- Lambda execution and SNS notification delivery.

\- Email alerts for security group rule creation and removal.

\- Python IAM access key audit execution.

\- Successful Git commit and GitHub repository upload.



\## 10. Project Limitations



Some AWS security services, including GuardDuty, Security Hub, and IAM Access Analyzer, are unavailable in the current AWS Builder account.



Therefore, CloudGuard uses custom monitoring and Python-based auditing to demonstrate important cloud security concepts.



Real-time IAM access key event monitoring is also limited by the account's regional restrictions. The project uses scheduled or manually triggered Python auditing instead.



\## 11. Future Enhancements



\- Complete Terraform infrastructure management.

\- Integrate TFLint and Checkov.

\- Develop a Jenkins CI/CD pipeline.

\- Automate Terraform validation and security checks.

\- Improve security reporting and documentation.

\- Extend monitoring to additional AWS activities.



\## 12. Project Status



The core AWS security monitoring and notification workflow has been implemented and tested.



Terraform connectivity and GitHub version control are established. DevSecOps automation and CI/CD integration are planned as the next development stages.



\---



\*\*Project:\*\* CloudGuard  

\*\*Domain:\*\* AWS Cloud Security and DevSecOps  

\*\*Repository:\*\* GitHub

