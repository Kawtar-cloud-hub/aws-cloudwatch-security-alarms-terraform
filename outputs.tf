output "cloudwatch_log_group_name" {
  value       = aws_cloudwatch_log_group.cloudtrail_logs.name
  description = "Name of the CloudWatch Log Group receiving CloudTrail events"
}

output "sns_topic_arn" {
  value       = aws_sns_topic.security_alerts.arn
  description = "ARN of the SNS Topic for security notifications"
}

output "cloudwatch_alarm_name" {
  value       = aws_cloudwatch_metric_alarm.root_usage_alarm.alarm_name
  description = "Name of the CloudWatch Alarm monitoring root account activity"
}
