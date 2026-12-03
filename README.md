# AWS S3-SNS-SQS-Lambda Event-Driven Pipeline

## Project Overview

This project implements an event-driven AWS architecture using Terraform. When an object is uploaded to an Amazon S3 bucket, an event notification is published to Amazon SNS, which distributes the message to an email subscriber and an Amazon SQS queue. AWS Lambda consumes messages from SQS and processes both JSON and plain-text payloads, with execution logs captured in Amazon CloudWatch.

## Architecture

**Amazon S3 → Amazon SNS → Amazon SQS → AWS Lambda → Amazon CloudWatch**

SNS also delivers email notifications to a subscribed email endpoint.

## AWS Services Used

- **Amazon S3:** Object storage and event notifications.
- **Amazon SNS:** Message distribution and email notifications.
- **Amazon SQS:** Reliable message queuing.
- **AWS Lambda:** Event-driven message processing.
- **AWS IAM:** Roles and permissions.
- **AWS KMS:** Encryption for SQS messages.
- **Amazon CloudWatch:** Lambda execution logs and monitoring.
- **Terraform:** Infrastructure as Code (IaC).

## Key Features

- Automated S3 object-created event notifications.
- SNS message fan-out to email and SQS.
- Lambda integration with SQS event source mapping.
- Support for JSON and plain-text messages.
- Encryption of SQS messages using AWS KMS.
- Centralized logging with CloudWatch.
- Infrastructure provisioning and management using Terraform.

## Deployment

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Learning Objectives

Demonstrate practical skills in AWS event-driven architecture, serverless computing, IAM permissions, encryption, message queuing, monitoring, and Terraform automation.

---
## Author

**Ifeanyi Anthony Emereonyekwe**

**Built with Terraform | AWS | Python**