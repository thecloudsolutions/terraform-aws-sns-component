variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional) The name of the topic. Topic names must be made up of only uppercase and lowercase ASCII letters, numbers, underscores, and hyphens, and must be between 1 and 256 characters long. For a FIFO (first-in-first-out) topic, the name must end with the .fifo suffix. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix"
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional) Creates a unique name beginning with the specified prefix. Conflicts with name"
}

variable "display_name" {
  type        = string
  default     = null
  description = "(Optional) The display name for the topic"
}

variable "policy" {
  type        = string
  default     = null
  description = "(Optional) The fully-formed AWS policy as JSON"
}

variable "delivery_policy" {
  type        = string
  default     = null
  description = "(Optional) The SNS delivery policy"
}

variable "application_success_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role permitted to receive success feedback for this topic"
}

variable "application_success_feedback_sample_rate" {
  type        = number
  default     = null
  description = "(Optional) Percentage of success to sample"
}

variable "application_failure_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) IAM role for failure feedback"
}

variable "http_success_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role permitted to receive success feedback for this topic"
}

variable "http_success_feedback_sample_rate" {
  type        = number
  default     = null
  description = "(Optional) Percentage of success to sample"
}

variable "http_failure_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) IAM role for failure feedback"
}

variable "kms_master_key_id" {
  type        = string
  default     = null
  description = "(Optional) The ID of an AWS-managed customer master key (CMK) for Amazon SNS or a custom CMK"
}

variable "signature_version" {
  type        = number
  default     = null
  description = "(Optional) If SignatureVersion should be 1 (SHA1) or 2 (SHA256). The signature version corresponds to the hashing algorithm used while creating the signature of the notifications, subscription confirmations, or unsubscribe confirmation messages sent by Amazon SNS."
}

variable "tracing_config" {
  type        = string
  default     = null
  description = "(Optional) Tracing mode of an Amazon SNS topic. Valid values: PassThrough, Active"
}

variable "fifo_topic" {
  type        = bool
  default     = false
  description = "(Optional) Boolean indicating whether or not to create a FIFO (first-in-first-out) topic (default is false)."
}

variable "fifo_throughput_scope" {
  type        = string
  default     = null
  description = "(Optional) Scope of FIFO topic throughput and deduplication. Valid values are Topic and MessageGroup."
}

variable "archive_policy" {
  type        = string
  default     = null
  description = "(Optional) The message archive policy for FIFO topics."
}

variable "content_based_deduplication" {
  type        = bool
  default     = null
  description = "(Optional) Enables content-based deduplication for FIFO topics"
}

variable "lambda_success_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role permitted to receive success feedback for this topic"
}

variable "lambda_success_feedback_sample_rate" {
  type        = number
  default     = null
  description = "(Optional) Percentage of success to sample"
}

variable "lambda_failure_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) IAM role for failure feedback"
}

variable "sqs_success_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role permitted to receive success feedback for this topic"
}

variable "sqs_success_feedback_sample_rate" {
  type        = number
  default     = null
  description = "(Optional) Percentage of success to sample"
}

variable "sqs_failure_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) IAM role for failure feedback"
}

variable "firehose_success_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) The IAM role permitted to receive success feedback for this topic"
}

variable "firehose_success_feedback_sample_rate" {
  type        = number
  default     = null
  description = "(Optional) Percentage of success to sample"
}

variable "firehose_failure_feedback_role_arn" {
  type        = string
  default     = null
  description = "(Optional) IAM role for failure feedback"
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to all modules."
}
