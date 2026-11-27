output "id" {
  value       = aws_sns_topic.this.id
  description = "The ARN of the SNS topic"
}

output "arn" {
  value       = aws_sns_topic.this.arn
  description = "The ARN of the SNS topic, as a more obvious property (clone of id)"
}

output "name" {
  value       = aws_sns_topic.this.name
  description = "The name of the SNS topic"
}

output "beginning_archive_time" {
  value       = aws_sns_topic.this.beginning_archive_time
  description = "The oldest timestamp at which a FIFO topic subscriber can start a replay."
}

output "owner" {
  value       = aws_sns_topic.this.owner
  description = "The AWS Account ID of the SNS topic owner"
}

output "tags_all" {
  value       = aws_sns_topic.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block"
}
