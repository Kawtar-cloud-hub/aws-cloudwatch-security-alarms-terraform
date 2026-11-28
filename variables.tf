variable "aws_region" {
type = string
default = "us-east-1"
description = "AWS region where resources will be deployed"
}

variable "project_prefix" {
type = string
default = "kawtar-sec-audit"
description = "Prefix used for naming CloudTrail, S3, and CloudWatch resources"
}

variable "alert_email" {
type = string
description = "Email address that will receive CloudWatch security alerts"
}
