output "topic_id" {
  value       = var.topic != null ? module.topic[0].id : null
  description = "The ARN of the SNS topic"
}

output "topic_arn" {
  value       = var.topic != null ? module.topic[0].arn : null
  description = "The ARN of the SNS topic, as a more obvious property (clone of id)"
}

output "topic_name" {
  value       = var.topic != null ? module.topic[0].name : null
  description = "The name of the SNS topic"
}

output "topic_beginning_archive_time" {
  value       = var.topic != null ? module.topic[0].beginning_archive_time : null
  description = "The oldest timestamp at which a FIFO topic subscriber can start a replay."
}

output "topic_owner" {
  value       = var.topic != null ? module.topic[0].owner : null
  description = "The AWS Account ID of the SNS topic owner"
}

output "topic_tags_all" {
  value       = var.topic != null ? module.topic[0].tags_all : null
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block"
}

output "policy_owner" {
  value       = var.policy != null ? module.policy[0].owner : null
  description = "The AWS Account ID of the SNS topic owner"
}

output "subscription_arns" {
  value       = { for subscription in keys(module.subscription) : subscription => module.subscription[subscription].arn }
  description = "ARN of the subscription"
}

output "subscription_confirmation_was_authenticated" {
  value       = { for subscription in keys(module.subscription) : subscription => module.subscription[subscription].confirmation_was_authenticated }
  description = "Whether the subscription confirmation request was authenticated"
}

output "subscription_ids" {
  value       = { for subscription in keys(module.subscription) : subscription => module.subscription[subscription].id }
  description = "ARN of the subscription"
}

output "subscription_owner_ids" {
  value       = { for subscription in keys(module.subscription) : subscription => module.subscription[subscription].owner_id }
  description = "AWS account ID of the subscription's owner"
}

output "subscription_pending_confirmations" {
  value       = { for subscription in keys(module.subscription) : subscription => module.subscription[subscription].pending_confirmation }
  description = "Whether the subscription has not been confirmed"
}

output "platform_application_ids" {
  value       = { for platform_application in keys(module.platform_application) : platform_application => module.platform_application[platform_application].id }
  description = "The ID of the SNS platform application"
}

output "platform_application_arns" {
  value       = { for platform_application in keys(module.platform_application) : platform_application => module.platform_application[platform_application].arn }
  description = "The ARN of the SNS platform application"
}
