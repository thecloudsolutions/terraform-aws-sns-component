module "topic" {
  source = "../resources/topic"

  count = var.topic != null ? 1 : 0

  region                                   = lookup(var.topic, "region", null)
  name                                     = lookup(var.topic, "name", null)
  name_prefix                              = lookup(var.topic, "name_prefix", null)
  display_name                             = lookup(var.topic, "display_name", null)
  policy                                   = var.policy == null ? lookup(var.topic, "policy", null) : var.policy.arn == null ? null : lookup(var.topic, "policy", null)
  delivery_policy                          = lookup(var.topic, "delivery_policy", null)
  application_success_feedback_role_arn    = lookup(var.topic, "application_success_feedback_role_arn", null)
  application_success_feedback_sample_rate = lookup(var.topic, "application_success_feedback_sample_rate", null)
  application_failure_feedback_role_arn    = lookup(var.topic, "application_failure_feedback_role_arn", null)
  http_success_feedback_role_arn           = lookup(var.topic, "http_success_feedback_role_arn", null)
  http_success_feedback_sample_rate        = lookup(var.topic, "http_success_feedback_sample_rate", null)
  http_failure_feedback_role_arn           = lookup(var.topic, "http_failure_feedback_role_arn", null)
  kms_master_key_id                        = lookup(var.topic, "kms_master_key_id", null)
  signature_version                        = lookup(var.topic, "signature_version", null)
  tracing_config                           = lookup(var.topic, "tracing_config", null)
  fifo_topic                               = lookup(var.topic, "fifo_topic", null)
  fifo_throughput_scope                    = lookup(var.topic, "fifo_throughput_scope", null)
  archive_policy                           = lookup(var.topic, "archive_policy", null)
  content_based_deduplication              = lookup(var.topic, "content_based_deduplication", null)
  lambda_success_feedback_role_arn         = lookup(var.topic, "lambda_success_feedback_role_arn", null)
  lambda_success_feedback_sample_rate      = lookup(var.topic, "lambda_success_feedback_sample_rate", null)
  lambda_failure_feedback_role_arn         = lookup(var.topic, "lambda_failure_feedback_role_arn", null)
  sqs_success_feedback_role_arn            = lookup(var.topic, "sqs_success_feedback_role_arn", null)
  sqs_success_feedback_sample_rate         = lookup(var.topic, "sqs_success_feedback_sample_rate", null)
  sqs_failure_feedback_role_arn            = lookup(var.topic, "sqs_failure_feedback_role_arn", null)
  firehose_success_feedback_role_arn       = lookup(var.topic, "firehose_success_feedback_role_arn", null)
  firehose_success_feedback_sample_rate    = lookup(var.topic, "firehose_success_feedback_sample_rate", null)
  firehose_failure_feedback_role_arn       = lookup(var.topic, "firehose_failure_feedback_role_arn", null)

  tags = lookup(var.topic, "tags", null)
}

module "data_protection_policy" {
  source = "../resources/topic_data_protection_policy"

  count = var.data_protection_policy != null ? 1 : 0

  region = var.data_protection_policy.region != null ? var.data_protection_policy.region : var.data_protection_policy.arn == null ? try(var.topic.region, null) : null
  arn    = var.data_protection_policy.arn != null ? var.data_protection_policy.arn : var.topic != null ? module.topic[0].arn : null

  policy = var.data_protection_policy.policy
}

module "policy" {
  source = "../resources/topic_policy"

  count = var.policy != null ? 1 : 0

  region = var.policy.region != null ? var.policy.region : var.policy.arn == null ? try(var.topic.region, null) : null
  arn    = var.policy.arn != null ? var.policy.arn : var.topic != null ? module.topic[0].arn : null

  policy = var.policy.policy
}

module "subscription" {
  source = "../resources/topic_subscription"

  for_each = var.subscriptions

  region    = each.value.region != null ? each.value.region : each.value.topic_arn == null ? try(var.topic.region, null) : null
  topic_arn = each.value.topic_arn != null ? each.value.topic_arn : var.topic != null ? module.topic[0].arn : null

  endpoint                        = each.value.endpoint
  protocol                        = each.value.protocol
  subscription_role_arn           = lookup(each.value, "subscription_role_arn", null)
  confirmation_timeout_in_minutes = lookup(each.value, "confirmation_timeout_in_minutes", null)
  delivery_policy                 = lookup(each.value, "delivery_policy", null)
  endpoint_auto_confirms          = lookup(each.value, "endpoint_auto_confirms", null)
  filter_policy                   = lookup(each.value, "filter_policy", null)
  filter_policy_scope             = lookup(each.value, "filter_policy_scope", null)
  raw_message_delivery            = lookup(each.value, "raw_message_delivery", null)
  redrive_policy                  = lookup(each.value, "redrive_policy", null)
  replay_policy                   = lookup(each.value, "replay_policy", null)

  depends_on = [module.policy]
}

module "sms_preferences" {
  source = "../resources/sms_preferences"

  count = var.sms_preferences != null ? 1 : 0

  region                                = lookup(var.sms_preferences, "region", null)
  monthly_spend_limit                   = lookup(var.sms_preferences, "monthly_spend_limit", null)
  delivery_status_iam_role_arn          = lookup(var.sms_preferences, "delivery_status_iam_role_arn", null)
  delivery_status_success_sampling_rate = lookup(var.sms_preferences, "delivery_status_success_sampling_rate", null)
  default_sender_id                     = lookup(var.sms_preferences, "default_sender_id", null)
  default_sms_type                      = lookup(var.sms_preferences, "default_sms_type", null)
  usage_report_s3_bucket                = lookup(var.sms_preferences, "usage_report_s3_bucket", null)
}

module "platform_application" {
  source = "../resources/platform_application"

  for_each = var.platform_applications

  region                           = lookup(each.value, "region", null)
  name                             = each.value.name
  platform                         = each.value.platform
  platform_credential              = each.value.platform_credential
  event_delivery_failure_topic_arn = lookup(each.value, "event_delivery_failure_topic_arn", null)
  event_endpoint_created_topic_arn = lookup(each.value, "event_endpoint_created_topic_arn", null)
  event_endpoint_deleted_topic_arn = lookup(each.value, "event_endpoint_deleted_topic_arn", null)
  event_endpoint_updated_topic_arn = lookup(each.value, "event_endpoint_updated_topic_arn", null)
  failure_feedback_role_arn        = lookup(each.value, "failure_feedback_role_arn", null)
  platform_principal               = lookup(each.value, "platform_principal", null)
  success_feedback_role_arn        = lookup(each.value, "success_feedback_role_arn", null)
  success_feedback_sample_rate     = lookup(each.value, "success_feedback_sample_rate", null)
  apple_platform_team_id           = lookup(each.value, "apple_platform_team_id", null)
  apple_platform_bundle_id         = lookup(each.value, "apple_platform_bundle_id", null)
}
