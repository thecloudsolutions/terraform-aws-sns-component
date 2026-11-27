output "sns_topic_ids" {
  value       = { for topic in keys(module.sns) : topic => module.sns[topic].topic_id }
  description = "The ARN of the SNS topic"
}

output "sns_topic_arns" {
  value       = { for topic in keys(module.sns) : topic => module.sns[topic].topic_arn }
  description = "The ARN of the SNS topic, as a more obvious property (clone of id)"
}

output "sns_topic_names" {
  value       = { for topic in keys(module.sns) : topic => module.sns[topic].topic_name }
  description = "The name of the SNS topic"
}

output "sns_topic_beginning_archive_times" {
  value       = { for topic in keys(module.sns) : topic => module.sns[topic].topic_beginning_archive_time }
  description = "The oldest timestamp at which a FIFO topic subscriber can start a replay."
}

output "sns_topic_owners" {
  value       = { for topic in keys(module.sns) : topic => module.sns[topic].topic_owner }
  description = "The AWS Account ID of the SNS topic owner"
}

output "sns_topic_tags_all" {
  value       = { for topic in keys(module.sns) : topic => module.sns[topic].topic_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block"
}

output "sns_policy_owners" {
  value       = { for policy in keys(module.sns) : policy => module.sns[policy].policy_owner }
  description = "The AWS Account ID of the SNS topic owner"
}

output "sns_subscription_arns" {
  value       = { for subscription in keys(module.sns) : subscription => module.sns[subscription].subscription_arns }
  description = "ARN of the subscription"
}

output "sns_subscription_confirmation_was_authenticated" {
  value       = { for subscription in keys(module.sns) : subscription => module.sns[subscription].subscription_confirmation_was_authenticated }
  description = "Whether the subscription confirmation request was authenticated"
}

output "sns_subscription_ids" {
  value       = { for subscription in keys(module.sns) : subscription => module.sns[subscription].subscription_ids }
  description = "ARN of the subscription"
}

output "sns_subscription_owner_ids" {
  value       = { for subscription in keys(module.sns) : subscription => module.sns[subscription].subscription_owner_ids }
  description = "AWS account ID of the subscription's owner"
}

output "sns_subscription_pending_confirmations" {
  value       = { for subscription in keys(module.sns) : subscription => module.sns[subscription].subscription_pending_confirmations }
  description = "Whether the subscription has not been confirmed"
}

output "sns_platform_application_ids" {
  value       = { for platform_application in keys(module.sns) : platform_application => module.sns[platform_application].platform_application_ids }
  description = "The ID of the SNS platform application"
}

output "sns_platform_application_arns" {
  value       = { for platform_application in keys(module.sns) : platform_application => module.sns[platform_application].platform_application_arns }
  description = "The ARN of the SNS platform application"
}
