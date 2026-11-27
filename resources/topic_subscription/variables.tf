variable "endpoint" {
  type        = string
  description = "(Required) Endpoint to send data to. The contents vary with the protocol."
}

variable "protocol" {
  type        = string
  description = "(Required) Protocol to use. Valid values are: sqs, sms, lambda, firehose, and application. Protocols email, email-json, http and https are also valid but partially supported."
}

variable "subscription_role_arn" {
  type        = string
  default     = null
  description = "(Required if protocol is firehose) ARN of the IAM role to publish to Kinesis Data Firehose delivery stream."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "topic_arn" {
  type        = string
  description = "(Required) ARN of the SNS topic to subscribe to."
}

variable "confirmation_timeout_in_minutes" {
  type        = number
  default     = null
  description = "(Optional) Integer indicating number of minutes to wait in retrying mode for fetching subscription arn before marking it as failure. Only applicable for http and https protocols. Default is 1."
}

variable "delivery_policy" {
  type        = string
  default     = null
  description = "(Optional) JSON String with the delivery policy (retries, backoff, etc.) that will be used in the subscription - this only applies to HTTP/S subscriptions."
}

variable "endpoint_auto_confirms" {
  type        = bool
  default     = null
  description = "(Optional) Whether the endpoint is capable of auto confirming subscription (e.g., PagerDuty). Default is false."
}

variable "filter_policy" {
  type        = string
  default     = null
  description = "(Optional) JSON String with the filter policy that will be used in the subscription to filter messages seen by the target resource."
}

variable "filter_policy_scope" {
  type        = string
  default     = null
  description = "(Optional) Whether filter_policy applies to MessageAttributes or MessageBody. Defaults to MessageAttributes."
}

variable "raw_message_delivery" {
  type        = bool
  default     = null
  description = "(Optional) Whether to enable raw message delivery (the original message is directly passed, not wrapped in JSON with the original message in the message property). Default is false."
}

variable "redrive_policy" {
  type        = string
  default     = null
  description = "(Optional) JSON String with the redrive policy that will be used in the subscription."
}

variable "replay_policy" {
  type        = string
  default     = null
  description = "(Optional) JSON String with the archived message replay policy that will be used in the subscription."
}
