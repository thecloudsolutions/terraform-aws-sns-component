variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "name" {
  type        = string
  description = "(Required) The friendly name for the SNS platform application"
}

variable "platform" {
  type        = string
  description = "(Required) The platform that the app is registered with. See Platform for supported platforms."
}

variable "platform_credential" {
  type        = string
  sensitive   = true
  description = "(Required) Application platform credential. The credential type depends on the platform. This sensitive value is stored in Terraform state."
}

variable "event_delivery_failure_topic_arn" {
  type        = string
  default     = null
  description = "(Optional) The ARN of the SNS Topic triggered when a delivery to any of the platform endpoints associated with your platform application encounters a permanent failure."
}

variable "event_endpoint_created_topic_arn" {
  type        = string
  default     = null
  description = "(Optional) The ARN of the SNS Topic triggered when a new platform endpoint is added to your platform application."
}

variable "event_endpoint_deleted_topic_arn" {
  type        = string
  default     = null
  description = "(Optional) The ARN of the SNS Topic triggered when an existing platform endpoint is deleted from your platform application."
}

variable "event_endpoint_updated_topic_arn" {
  type        = string
  default     = null
  description = "(Optional) The ARN of the SNS Topic triggered when an existing platform endpoint is changed from your platform application."
}

variable "failure_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role ARN permitted to receive failure feedback for this application and give SNS write access to use CloudWatch logs on your behalf."
}

variable "platform_principal" {
  type        = string
  default     = null
  sensitive   = true
  description = "(Optional) Application platform principal. The principal type depends on the platform. This sensitive value is stored in Terraform state."
}

variable "success_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role ARN permitted to receive success feedback for this application and give SNS write access to use CloudWatch logs on your behalf."
}

variable "success_feedback_sample_rate" {
  type        = string
  default     = null
  description = "(Optional) The sample rate percentage (0-100) of successfully delivered messages."
}

variable "apple_platform_team_id" {
  type        = string
  default     = null
  description = "(Required ONLY when using APNS token credentials, not used otherwise) The identifier that's assigned to your Apple developer account team. Must be 10 alphanumeric characters."
}

variable "apple_platform_bundle_id" {
  type        = string
  default     = null
  description = "(Required ONLY when using APNS token credentials, not used otherwise) The bundle identifier that's assigned to your iOS app. May only include alphanumeric characters, hyphens (-), and periods (.)."
}
