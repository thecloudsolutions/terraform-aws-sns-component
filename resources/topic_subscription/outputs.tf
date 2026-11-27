output "arn" {
  value       = aws_sns_topic_subscription.this.arn
  description = "ARN of the subscription"
}

output "confirmation_was_authenticated" {
  value       = aws_sns_topic_subscription.this.confirmation_was_authenticated
  description = "Whether the subscription confirmation request was authenticated"
}

output "id" {
  value       = aws_sns_topic_subscription.this.id
  description = "ARN of the subscription"
}

output "owner_id" {
  value       = aws_sns_topic_subscription.this.owner_id
  description = "AWS account ID of the subscription's owner"
}

output "pending_confirmation" {
  value       = aws_sns_topic_subscription.this.pending_confirmation
  description = "hether the subscription has not been confirmed"
}