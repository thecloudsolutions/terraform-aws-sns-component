variable "topic" {
  type = object({
    region = optional(string)
    # (Optional) Region where the topic is managed.
    name                                     = optional(string)
    name_prefix                              = optional(string)
    display_name                             = optional(string)
    policy                                   = optional(string)
    delivery_policy                          = optional(string)
    application_success_feedback_role_arn    = optional(string)
    application_success_feedback_sample_rate = optional(number)
    application_failure_feedback_role_arn    = optional(string)
    http_success_feedback_role_arn           = optional(string)
    http_success_feedback_sample_rate        = optional(number)
    http_failure_feedback_role_arn           = optional(string)
    kms_master_key_id                        = optional(string)
    signature_version                        = optional(number)
    tracing_config                           = optional(string)
    fifo_topic                               = optional(bool)
    fifo_throughput_scope                    = optional(string)
    archive_policy                           = optional(string)
    content_based_deduplication              = optional(bool)
    lambda_success_feedback_role_arn         = optional(string)
    lambda_success_feedback_sample_rate      = optional(number)
    lambda_failure_feedback_role_arn         = optional(string)
    sqs_success_feedback_role_arn            = optional(string)
    sqs_success_feedback_sample_rate         = optional(number)
    sqs_failure_feedback_role_arn            = optional(string)
    firehose_success_feedback_role_arn       = optional(string)
    firehose_success_feedback_sample_rate    = optional(number)
    firehose_failure_feedback_role_arn       = optional(string)
    tags                                     = optional(map(string))
  })

  default = null
}

variable "data_protection_policy" {
  type = object({
    region = optional(string)
    # (Optional) Region where the data protection policy is managed.
    arn    = optional(string)
    policy = string
  })

  default = null
}

variable "policy" {
  type = object({
    region = optional(string)
    # (Optional) Region where the topic policy is managed.
    arn    = optional(string)
    policy = string
  })

  description = "Topic access policy. When arn is omitted, this manages the created topic instead of topic.policy. Manage each topic policy through only one resource."
  default     = null
}

variable "subscriptions" {
  type = map(object({
    region = optional(string)
    # (Optional) Region where the subscription is managed.
    topic_arn                       = optional(string)
    endpoint                        = string
    protocol                        = string
    subscription_role_arn           = optional(string)
    confirmation_timeout_in_minutes = optional(number)
    delivery_policy                 = optional(string)
    endpoint_auto_confirms          = optional(bool)
    filter_policy                   = optional(string)
    filter_policy_scope             = optional(string)
    # (Optional) Whether filter_policy applies to MessageAttributes or MessageBody.
    raw_message_delivery = optional(bool)
    redrive_policy       = optional(string)
    replay_policy        = optional(string)
  }))

  default = {}
}

variable "sms_preferences" {
  type = object({
    region = optional(string)
    # (Optional) Region where SMS preferences are managed.
    monthly_spend_limit                   = optional(number)
    delivery_status_iam_role_arn          = optional(string)
    delivery_status_success_sampling_rate = optional(string)
    default_sender_id                     = optional(string)
    default_sms_type                      = optional(string)
    usage_report_s3_bucket                = optional(string)
  })

  description = "Account SMS preferences. Configure only once per AWS account and Region; a topic is not required."
  default     = null
}

variable "platform_applications" {
  type = map(object({
    region                           = optional(string)
    name                             = string
    platform                         = string
    platform_credential              = string
    event_delivery_failure_topic_arn = optional(string)
    event_endpoint_created_topic_arn = optional(string)
    event_endpoint_deleted_topic_arn = optional(string)
    event_endpoint_updated_topic_arn = optional(string)
    failure_feedback_role_arn        = optional(string)
    platform_principal               = optional(string)
    success_feedback_role_arn        = optional(string)
    success_feedback_sample_rate     = optional(string)
    apple_platform_team_id           = optional(string)
    apple_platform_bundle_id         = optional(string)
  }))

  default = {}
}
