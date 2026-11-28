# Setting Up AWS CloudWatch Alarms for CloudTrail Security Events with Terraform

An Infrastructure as Code (IaC) project using Terraform to monitor security events via **AWS CloudTrail**, forward logs to **Amazon CloudWatch Logs** and archive them in **Amazon S3**, and trigger **CloudWatch Alarms** that send email notifications through **Amazon SNS**.

## Architecture Overview

1. **AWS CloudTrail** captures account activity and security-related management events, sending logs to an **S3 Bucket** and a **CloudWatch Log Group**.
2. **CloudWatch Metric Filter** scans incoming log events for matching security patterns and increments a custom metric.
3. **CloudWatch Alarm** evaluates the custom metric and switches to `ALARM` when the threshold is breached.
4. **Amazon SNS** publishes email notifications to confirmed subscriber addresses.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) installed
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials/permissions
- An active AWS account

## Project Structure

```text
setting-up-aws-cloudwatch-alarms-for-cloudtrail-security-events-with-terraform/
├── main.tf          # CloudTrail, S3, CloudWatch Logs, Metric Filter, Alarm, and SNS resources
├── variables.tf     # Input variables (e.g., region, project prefix, alert_email)
├── outputs.tf       # Helpful resource outputs
└── README.md        # Project documentation
```

## Usage

1. **Initialize Terraform:**
   ```bash
   terraform init
   ```

2. **Review the execution plan:**
   ```bash
   terraform plan -var="alert_email=your-email@example.com"
   ```

3. **Apply the configuration:**
   ```bash
   terraform apply -var="alert_email=your-email@example.com"
   ```

4. **Confirm SNS Subscription:**
   Check your email inbox and click the confirmation link sent by Amazon SNS so you receive alert notifications.

## Cleanup

To avoid ongoing charges after testing, destroy all resources created by Terraform:

```bash
terraform destroy -var="alert_email=your-email@example.com"
```
