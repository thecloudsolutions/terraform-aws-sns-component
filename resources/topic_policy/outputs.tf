output "owner" {
  value       = aws_sns_topic_policy.this.owner
  description = "The AWS Account ID of the SNS topic owner"
}