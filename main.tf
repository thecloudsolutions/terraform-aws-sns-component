module "sns" {
  source = "./module"

  for_each = var.sns_map

  topic                  = each.value.topic
  data_protection_policy = lookup(each.value, "data_protection_policy", null)
  policy                 = lookup(each.value, "policy", null)
  subscriptions          = lookup(each.value, "subscriptions", {})
  sms_preferences        = lookup(each.value, "sms_preferences", null)
  platform_applications  = lookup(each.value, "platform_applications", {})
}
