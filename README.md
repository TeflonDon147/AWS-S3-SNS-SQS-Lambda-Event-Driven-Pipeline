# AWS S3 Event-Driven Email Notification Using Terraform

## Project Overview

This project demonstrates how to build an event-driven notification system on AWS using Terraform.

Amazon S3 is configured to automatically trigger event notifications whenever a new object is uploaded to an S3 bucket. Amazon SNS receives the event and delivers an email notification to a subscribed email address.

The entire infrastructure is provisioned and managed using Terraform (Infrastructure as Code).

## Architecture

**Amazon S3 → Amazon SNS → Email Notification**

1. A user uploads an object to an Amazon S3 bucket.
2. S3 detects the object creation event.
3. S3 publishes the event notification to an SNS topic.
4. SNS delivers the notification to the confirmed email subscriber.

## AWS Services Used

- **Amazon S3:** Object storage and event notification source.
- **Amazon SNS:** Publish/Subscribe messaging service.
- **Amazon IAM:** Resource-based permissions allowing S3 to publish to SNS.
- **Amazon CloudWatch:** AWS monitoring and troubleshooting.
- **Terraform:** Infrastructure provisioning and management.

## Terraform Resources Implemented

- `aws_s3_bucket`
- `aws_s3_bucket_versioning`
- `aws_sns_topic`
- `aws_sns_topic_policy`
- `aws_sns_topic_subscription`
- `aws_s3_bucket_notification`
- `aws_iam_policy_document`

## Key Features

- Automated email notifications on S3 object creation.
- Event-driven communication between AWS services.
- Secure SNS topic policy restricting publishing to the designated S3 bucket.
- Email subscription confirmation.
- Infrastructure deployment and management using Terraform.

## Deployment Instructions

### 1. Clone the repository

```bash
git clone <your-repository-url>
cd <repository-name>
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Format and validate the configuration

```bash
terraform fmt -recursive
terraform validate
```

### 4. Configure your email address

Update `terraform.tfvars`:

```hcl
notification_email = "your-email@example.com"
```

### 5. Review and deploy

```bash
terraform plan
terraform apply
```

### 6. Confirm your email subscription

Check your inbox for the Amazon SNS subscription confirmation email and click the confirmation link.

### 7. Test the notification

Upload a new object to the configured S3 bucket and verify that an email notification is received.

## Learning Outcomes

Through this project, I gained practical experience with:

- AWS event-driven architecture.
- Terraform resource dependencies and references.
- AWS IAM resource-based policies.
- S3 event notification configurations.
- SNS topics and email subscriptions.
- Infrastructure as Code and cloud automation.

## Author

**Ifeanyi Anthony Emereonyekwe**

DevOps Engineer | AWS | Kubernetes | Terraform