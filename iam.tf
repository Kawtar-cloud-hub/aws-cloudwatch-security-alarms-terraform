data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# IAM Role assumed by CloudTrail
resource "aws_iam_role" "cloudtrail_cw_role" {
  name = "${var.project_prefix}-cloudtrail-cw-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# Policy allowing CloudTrail to create streams and put log events
resource "aws_iam_role_policy" "cloudtrail_cw_policy" {
  name = "${var.project_prefix}-cloudtrail-cw-policy"
  role = aws_iam_role.cloudtrail_cw_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AWSCloudTrailCreateLogStreamAndPutEvents"
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "${aws_cloudwatch_log_group.cloudtrail_logs.arn}:*"
      }
    ]
  })
}
