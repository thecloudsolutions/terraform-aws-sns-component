<!-- markdownlint-disable -->
[![Release](https://img.shields.io/github/v/release/thecloudsolutions/terraform-aws-sns-component?style=for-the-badge&color=6150E8)](https://github.com/thecloudsolutions/terraform-aws-sns-component/releases)
[![Commit](https://img.shields.io/github/last-commit/thecloudsolutions/terraform-aws-sns-component?style=for-the-badge&color=FF9800)](https://github.com/thecloudsolutions/terraform-aws-sns-component/commits)
[![Issues](https://img.shields.io/github/issues/thecloudsolutions/terraform-aws-sns-component?style=for-the-badge&color=BB019E)](https://github.com/thecloudsolutions/terraform-aws-sns-component/issues)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-009FD2?style=for-the-badge)](#requirements)
[![License](https://img.shields.io/github/license/thecloudsolutions/terraform-aws-sns-component?style=for-the-badge&color=3FB950)](https://github.com/thecloudsolutions/terraform-aws-sns-component/blob/main/LICENSE)

# terraform-aws-sns-component

[![Cloud Solutions Banner][banner]](https://thecloudsolutions.com/)

[![Sponsor Us](https://img.shields.io/badge/sponsor_us-FF9800?style=for-the-badge)](https://github.com/sponsors/thecloudsolutions)
[![Hire Us](https://img.shields.io/badge/hire_us-009FD2?style=for-the-badge)](https://thecloudsolutions.com/contact-us)
[![Maintained By](https://img.shields.io/badge/maintained_by-Cloud_Solutions-6150E8?style=for-the-badge)](https://thecloudsolutions.com/)

## Description

Terraform component that creates and manages Amazon SNS standard and FIFO topics, subscriptions, access policies, data protection policies, SMS preferences, and platform applications. Supports message filtering, delivery retry policies, dead-letter configuration, message archiving and replay, and server-side encryption.

## Variable Naming

In all Cloud Solutions **components** and **modules**, we intentionally use the _map suffix for input variables that accept map(object(...)).

For example:
```hcl
variable "sns_map" {
  type        = map(object({ ... }))
  description = "Keyed collection of sns definitions"
}
```
⚠️ This is a deliberate deviation from [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style).

We fully acknowledge that this naming convention does not follow the Terraform style guide, which recommends naming variables based on what they represent, not how they're implemented. We understand this, and want to emphasize:

1. This is a deliberate, informed decision, not an oversight.
2. Our primary goal is clarity and consistency for developers using our modules.
3. The intent is to give users immediate understanding of what kind of structure they're supplying.

### ✅ Why we made this decision (for our components and modules only)

This convention exists only within our components and modules structure. Here's why it works well for us:

1. Instant clarity for users - The _map suffix immediately signals that the variable supports multiple instances, each keyed by name. This avoids confusion around whether a variable is singular or plural.
2. Uniformity across all resources - Instead of struggling with awkward plurals (like kmses, rdses, vpcs, cloudfronts, account_managements) or inconsistent suffixes (_configs, _definitions, etc.), we use one simple, predictable pattern.
3. Avoids naming collisions - The _map suffix never conflicts with native Terraform or AWS resource types.
4. Future-proof for contributors - When contributors see _map, they can safely assume the structure is a map(object(...)) without checking variables.tf.

### 🙌 What this means for contributors

If you're contributing to Cloud Solutions components or modules, please:

1. Use the _map suffix when introducing a new map(object(...)) variable.
2. Follow the naming pattern consistently: rds_map, vpc_map, cloudfront_map, etc.
3. Don't apply this convention to Terraform projects outside components or modules - it's a local convention, not a global best practice.

If you have strong opinions or ideas for evolving this standard, you're welcome to open a discussion.

## Usage

```hcl
module "terraform-aws-sns-component" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-sns-component.git"
  # Cloud Solutions recommends to pin every module to a specific version
  # ?ref=x.x.x

  # Required variables
  sns_map = {
    key = <value>
  }
}
```

> [!IMPORTANT]
> In our examples we don't pin modules to specific versions to keep the documentation aligned with the latest releases.
> However, for your own projects, we recommend to pin each module to the exact version you're using. This approach helps maintain the stability of your infrastructure.
> Additionally, adopting a structured process for version updates will help prevent unexpected changes.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_sns"></a> [sns](#module\_sns) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_sns_map"></a> [sns\_map](#input\_sns\_map) | Keyed collection of sns definitions | <pre>map(object({<br/>    topic = optional(object({<br/>      region                                   = optional(string)<br/>      name                                     = optional(string)<br/>      name_prefix                              = optional(string)<br/>      display_name                             = optional(string)<br/>      policy                                   = optional(string)<br/>      delivery_policy                          = optional(string)<br/>      application_success_feedback_role_arn    = optional(string)<br/>      application_success_feedback_sample_rate = optional(number)<br/>      application_failure_feedback_role_arn    = optional(string)<br/>      http_success_feedback_role_arn           = optional(string)<br/>      http_success_feedback_sample_rate        = optional(number)<br/>      http_failure_feedback_role_arn           = optional(string)<br/>      kms_master_key_id                        = optional(string)<br/>      signature_version                        = optional(number)<br/>      tracing_config                           = optional(string)<br/>      fifo_topic                               = optional(bool)<br/>      fifo_throughput_scope                    = optional(string)<br/>      archive_policy                           = optional(string)<br/>      content_based_deduplication              = optional(bool)<br/>      lambda_success_feedback_role_arn         = optional(string)<br/>      lambda_success_feedback_sample_rate      = optional(number)<br/>      lambda_failure_feedback_role_arn         = optional(string)<br/>      sqs_success_feedback_role_arn            = optional(string)<br/>      sqs_success_feedback_sample_rate         = optional(number)<br/>      sqs_failure_feedback_role_arn            = optional(string)<br/>      firehose_success_feedback_role_arn       = optional(string)<br/>      firehose_success_feedback_sample_rate    = optional(number)<br/>      firehose_failure_feedback_role_arn       = optional(string)<br/>      tags                                     = optional(map(string))<br/>    }))<br/><br/>    data_protection_policy = optional(object({<br/>      region = optional(string)<br/>      arn    = optional(string)<br/>      policy = string<br/>    }))<br/><br/>    policy = optional(object({<br/>      # When arn is omitted, this manages the created topic instead of topic.policy.<br/>      region = optional(string)<br/>      arn    = optional(string)<br/>      policy = string<br/>    }))<br/><br/>    subscriptions = optional(map(object({<br/>      region                          = optional(string)<br/>      topic_arn                       = optional(string)<br/>      endpoint                        = string<br/>      protocol                        = string<br/>      subscription_role_arn           = optional(string)<br/>      confirmation_timeout_in_minutes = optional(number)<br/>      delivery_policy                 = optional(string)<br/>      endpoint_auto_confirms          = optional(bool)<br/>      filter_policy                   = optional(string)<br/>      filter_policy_scope             = optional(string)<br/>      raw_message_delivery            = optional(bool)<br/>      redrive_policy                  = optional(string)<br/>      replay_policy                   = optional(string)<br/>    })), {})<br/><br/>    sms_preferences = optional(object({<br/>      # Configure only once per AWS account and Region; a topic is not required.<br/>      region                                = optional(string)<br/>      monthly_spend_limit                   = optional(number)<br/>      delivery_status_iam_role_arn          = optional(string)<br/>      delivery_status_success_sampling_rate = optional(string)<br/>      default_sender_id                     = optional(string)<br/>      default_sms_type                      = optional(string)<br/>      usage_report_s3_bucket                = optional(string)<br/>    }))<br/><br/>    platform_applications = optional(map(object({<br/>      region                           = optional(string)<br/>      name                             = string<br/>      platform                         = string<br/>      platform_credential              = string<br/>      event_delivery_failure_topic_arn = optional(string)<br/>      event_endpoint_created_topic_arn = optional(string)<br/>      event_endpoint_deleted_topic_arn = optional(string)<br/>      event_endpoint_updated_topic_arn = optional(string)<br/>      failure_feedback_role_arn        = optional(string)<br/>      platform_principal               = optional(string)<br/>      success_feedback_role_arn        = optional(string)<br/>      success_feedback_sample_rate     = optional(string)<br/>      apple_platform_team_id           = optional(string)<br/>      apple_platform_bundle_id         = optional(string)<br/>    })), {})<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_sns_topic_ids"></a> [sns\_topic\_ids](#output\_sns\_topic\_ids) | The ARN of the SNS topic |
| <a name="output_sns_topic_arns"></a> [sns\_topic\_arns](#output\_sns\_topic\_arns) | The ARN of the SNS topic, as a more obvious property (clone of id) |
| <a name="output_sns_topic_names"></a> [sns\_topic\_names](#output\_sns\_topic\_names) | The name of the SNS topic |
| <a name="output_sns_topic_beginning_archive_times"></a> [sns\_topic\_beginning\_archive\_times](#output\_sns\_topic\_beginning\_archive\_times) | The oldest timestamp at which a FIFO topic subscriber can start a replay. |
| <a name="output_sns_topic_owners"></a> [sns\_topic\_owners](#output\_sns\_topic\_owners) | The AWS Account ID of the SNS topic owner |
| <a name="output_sns_topic_tags_all"></a> [sns\_topic\_tags\_all](#output\_sns\_topic\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block |
| <a name="output_sns_policy_owners"></a> [sns\_policy\_owners](#output\_sns\_policy\_owners) | The AWS Account ID of the SNS topic owner |
| <a name="output_sns_subscription_arns"></a> [sns\_subscription\_arns](#output\_sns\_subscription\_arns) | ARN of the subscription |
| <a name="output_sns_subscription_confirmation_was_authenticated"></a> [sns\_subscription\_confirmation\_was\_authenticated](#output\_sns\_subscription\_confirmation\_was\_authenticated) | Whether the subscription confirmation request was authenticated |
| <a name="output_sns_subscription_ids"></a> [sns\_subscription\_ids](#output\_sns\_subscription\_ids) | ARN of the subscription |
| <a name="output_sns_subscription_owner_ids"></a> [sns\_subscription\_owner\_ids](#output\_sns\_subscription\_owner\_ids) | AWS account ID of the subscription's owner |
| <a name="output_sns_subscription_pending_confirmations"></a> [sns\_subscription\_pending\_confirmations](#output\_sns\_subscription\_pending\_confirmations) | Whether the subscription has not been confirmed |
| <a name="output_sns_platform_application_ids"></a> [sns\_platform\_application\_ids](#output\_sns\_platform\_application\_ids) | The ID of the SNS platform application |
| <a name="output_sns_platform_application_arns"></a> [sns\_platform\_application\_arns](#output\_sns\_platform\_application\_arns) | The ARN of the SNS platform application |

## Quick Start

The project is under active development, and we welcome all contributors! 🎉
  
Before you start, please review our [Contributor Guidelines](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) to understand the expectations and processes.
  
Follow these steps to get started:
  
---
  
### 1. **Fork the Repository**
- Click the **"Fork"** button on the repository's GitHub page to create a copy under your GitHub account.

> [!TIP]
> If you're new to GitHub, check out the [GitHub Docs](https://docs.github.com/en/get-started) to familiarize yourself with key concepts like forking, branching, and pull requests.
  
### 2. **Clone the Fork**
- Clone your fork to your local machine using:
  ```bash
  git clone https://github.com/<your-username>/<repository-name>.git
  ```
  
### 3. **Create a Branch**
- Create a new branch for your contribution:
  ```bash
  git checkout -b your-feature-name
  ```
  
### 4. **Make Changes**
- Implement your changes in the codebase.
- Ensure you follow the project's style guide and standards.
  
> [!WARNING]
> Always adhere to the project's coding standards and best practices outlined in the [CONTRIBUTING.md](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) file.
    
### 5. **Test Your Changes**
- Run tests to verify your changes locally.
- Follow any project-specific testing instructions.
    
### 6. **Commit Your Changes**
- Stage and commit your changes with a clear and concise message:
  ```bash
  git add .
  git commit -m "Add description of the change"
  ```

> [!NOTE]
> Use meaningful commit messages in the present tense (e.g., "Add feature X" instead of "Added feature X").
  
### 7. **Push Your Branch**
- Push your branch to your fork:
  ```bash
  git push origin your-feature-name
  ```
    
### 8. **Open a Pull Request (PR)**
- Navigate to the original repository and click the **"New Pull Request"** button.
- Select your branch and submit your PR following the [Pull Request template](https://github.com/thecloudsolutions/.github/blob/main/.github/PULL_REQUEST_TEMPLATE/pull_request_template.md).
- Use keywords like `Closes #123` to link your PR to a related issue.
  
### **🎉 Congratulations, you’ve made your first contribution! 🎉**  
We appreciate your effort and look forward to reviewing your work.

## About Us

**Cloud Solutions: Innovating Open Source for AWS & DevOps**

Cloud Solutions creates and maintains free, open-source tools to help startups thrive in the AWS Cloud and DevOps space. Our mission is to make advanced technology accessible to businesses of all sizes.

With years of experience and a commitment to innovation, we design solutions that simplify workflows, encourage collaboration, and drive growth - removing cost barriers along the way. Every contribution brings us closer to a future where technology empowers all.

Your support makes everything we do possible.

Thank you for being part of our journey to empower innovation and build a stronger Open Source future!

## Contributing

The project is under active development, and we welcome all contributors! 🎉 

Before you start, please review our [Contributor Guidelines](CONTRIBUTING.md) to understand the expectations and processes.

## Blog

Link to our [blog](https://thecloudsolutions.com/blog), where you can explore in-depth articles. Gain valuable insights and expert analysis on AWS cloud solution strategies and trends.

## License

The project is 100% Open Source and licensed under the [APACHE2](LICENSE).

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2020-2026 [Cloud Solutions](https://thecloudsolutions.com)

[banner]: https://github.com/thecloudsolutions/.github/blob/main/profile/banner.png