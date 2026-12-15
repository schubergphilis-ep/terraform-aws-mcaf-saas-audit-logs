// This is the main entry point to the module.
//
// All supported sources are allowed in a validation rule in `var.sources` variable.
//
// When adding a new source, add a new block to `local.source_defaults`  with it's default values.
//
// If a source requires additional resources not coverd by the generic `audit-lambda` module,
// put these resources in a separate file named after the source, e.g. `terraform-cloud.tf`.
//
locals {
  # S3 bucket names are limited to 63 characters: truncate var.bucket_base_name to fit the suffix of each access logs
  # bucket, and trim any "-" or "." the truncation leaves at the end. A base name that fits is used as is, so the names
  # of existing access logs buckets don't change.
  access_logs_bucket_names = {
    audit_logs     = "${length(var.bucket_base_name) > 38 ? trim(substr(var.bucket_base_name, 0, 38), "-.") : var.bucket_base_name}-access-logs-${data.aws_caller_identity.current.account_id}"
    lambda_package = "${length(var.bucket_base_name) > 31 ? trim(substr(var.bucket_base_name, 0, 31), "-.") : var.bucket_base_name}-lambda-access-logs-${data.aws_caller_identity.current.account_id}"
  }

  bucket_lifecycle_rules = {
    access-logs = {
      id                                = "access-logs"
      enabled                           = true
      abort_incomplete_multipart_upload = { days_after_initiation = 3 }
      expiration                        = { days = var.s3_access_logging.expiration_days }
      noncurrent_version_expiration     = { noncurrent_days = 7 }
      transition                        = [{ days = var.s3_access_logging.transition_days, storage_class = var.s3_access_logging.transition_storage_class }]
    }
    basic = {
      id                                = "basic"
      enabled                           = true
      abort_incomplete_multipart_upload = { days_after_initiation = 3 }
      expiration                        = { days = 730 }
      noncurrent_version_expiration     = { noncurrent_days = 7 }
    }
    expired-delete-markers = {
      id         = "expired-delete-markers"
      enabled    = true
      expiration = { expired_object_delete_marker = true }
    }
    one-year-tiered = {
      id                                = "one-year-tiered"
      enabled                           = true
      abort_incomplete_multipart_upload = { days_after_initiation = 3 }
      expiration                        = { days = 365 }
      noncurrent_version_expiration     = { noncurrent_days = 30 }
      transition                        = [{ days = 90, storage_class = "GLACIER_IR" }]
    }
  }

  create_bucket = var.create_bucket == true && var.create_bucket_per_source == false && var.created_bucket_names == null

  created_bucket_names = local.create_bucket ? {
    audit_logs     = module.bucket_for_audit_logs[0].name
    lambda_package = module.bucket_for_lambda_package[0].name
  } : {}

  kms_key_arn = var.kms_key_arn != null ? var.kms_key_arn : module.kms_key[0].arn
  region      = data.aws_region.current.region

  source_defaults = {
    gitlab = {
      api_url      = "https://gitlab.com/api/v4"
      service_name = "GitLab"
    }

    okta = {
      service_name = "Okta"
    }

    terraform-cloud = {
      api_url           = "https://app.terraform.io/api/v2/organization/audit-trail"
      dead_letter_queue = try(aws_sqs_queue.terraform_cloud_audit_log_dlq[0].arn, null)
      lambda_policy     = try(data.aws_iam_policy_document.terraform_cloud[0].json, null)
      service_name      = "Terraform Cloud"

      environment = try(
        {
          QUEUE_URL   = aws_sqs_queue.terraform_cloud_audit_log[0].id
          DLQ_URL     = aws_sqs_queue.terraform_cloud_audit_log_dlq[0].id
          MAX_RETRIES = "5"
        },
        null
      )
    }
  }

  # api_token is skipped by the null check: a token created in the same run is unknown at plan time, and an unknown
  # filter condition makes the whole source unknown, forcing replacement of every resource named after it.
  sources_no_null = {
    for source, config in var.sources : source => {
      for name, value in config : name => value if name == "api_token" ? true : value != null
    }
  }

  sources = {
    for source, config in local.sources_no_null :
    source => merge(local.source_defaults[source], config)
  }
}

data "aws_caller_identity" "current" {}

data "aws_region" "current" {
  region = var.region
}

module "bucket_for_audit_logs" {
  count = local.create_bucket ? 1 : 0

  source  = "schubergphilis-ep/mcaf-s3/aws"
  version = "~> 4.0.0"

  region            = var.region
  name              = "${var.bucket_base_name}-${data.aws_caller_identity.current.account_id}"
  kms_key_arn       = local.kms_key_arn
  lifecycle_rule    = [local.bucket_lifecycle_rules["one-year-tiered"]]
  object_lock_mode  = var.object_locking.mode
  object_lock_years = var.object_locking.years
  versioning        = true
  tags              = var.tags

  logging = var.s3_access_logging.enabled ? {
    target_bucket = module.bucket_for_access_logs[0].name
    target_prefix = "access-logs/"
    target_object_key_format = {
      format_type           = "partitioned"
      partition_date_source = "EventTime"
    }
  } : null
}

module "bucket_for_access_logs" {
  count = local.create_bucket && var.s3_access_logging.enabled ? 1 : 0

  source  = "schubergphilis-ep/mcaf-s3/aws"
  version = "~> 4.0.0"

  region                     = var.region
  name                       = local.access_logs_bucket_names["audit_logs"]
  logging_source_bucket_arns = [module.bucket_for_audit_logs[0].arn]
  versioning                 = true
  tags                       = var.tags

  lifecycle_rule = [
    local.bucket_lifecycle_rules["access-logs"],
    local.bucket_lifecycle_rules["expired-delete-markers"],
  ]
}

module "bucket_for_lambda_package" {
  count = local.create_bucket ? 1 : 0

  source  = "schubergphilis-ep/mcaf-s3/aws"
  version = "~> 4.0.0"

  region         = var.region
  name           = "${var.bucket_base_name}-lambda-${data.aws_caller_identity.current.account_id}"
  kms_key_arn    = local.kms_key_arn
  lifecycle_rule = [local.bucket_lifecycle_rules["basic"]]
  versioning     = true
  tags           = var.tags

  logging = var.s3_access_logging.enabled ? {
    target_bucket = module.bucket_for_lambda_package_access_logs[0].name
    target_prefix = "access-logs/"
    target_object_key_format = {
      format_type           = "partitioned"
      partition_date_source = "EventTime"
    }
  } : null
}

module "bucket_for_lambda_package_access_logs" {
  count = local.create_bucket && var.s3_access_logging.enabled ? 1 : 0

  source  = "schubergphilis-ep/mcaf-s3/aws"
  version = "~> 4.0.0"

  region                     = var.region
  name                       = local.access_logs_bucket_names["lambda_package"]
  logging_source_bucket_arns = [module.bucket_for_lambda_package[0].arn]
  versioning                 = true
  tags                       = var.tags

  lifecycle_rule = [
    local.bucket_lifecycle_rules["access-logs"],
    local.bucket_lifecycle_rules["expired-delete-markers"],
  ]
}

module "lambda" {
  for_each = local.sources

  source = "./modules/audit-lambda"

  api_token                    = each.value.api_token
  api_url                      = each.value.api_url
  bucket_base_name             = var.create_bucket_per_source ? try(each.value.bucket_base_name, "${each.key}-audit-logs") : var.bucket_base_name
  bucket_prefix                = try(each.value.bucket_prefix, each.key)
  compress_audit_logs          = try(each.value.compress_audit_logs, var.compress_audit_logs)
  create_bucket                = local.create_bucket != true
  created_bucket_names         = var.created_bucket_names != null ? var.created_bucket_names : local.created_bucket_names
  dead_letter_queue            = try(each.value.dead_letter_queue, null)
  environment                  = try(each.value.environment, null)
  kms_key_arn                  = local.kms_key_arn
  lambda_log_level             = each.value.lambda_log_level
  lambda_log_retention         = var.lambda_log_retention
  lambda_memory_size           = try(each.value.lambda_memory_size, null)
  lambda_name                  = try(each.value.lambda_name, "${each.key}-audit-log-fetcher")
  lambda_pkg_path              = "${path.module}/files/pkg/lambda_${each.key}_python${var.python_version}.zip"
  lambda_policy                = try(each.value.lambda_policy, null)
  object_locking               = var.object_locking
  python_version               = var.python_version
  s3_access_logging            = var.s3_access_logging
  schedule_expression_timezone = var.schedule_expression_timezone
  scheduled_time               = var.scheduled_time
  secret_name                  = try(each.value.secret_name, "/audit-log-tokens/${each.key}")
  service_name                 = each.value.service_name
  subnet_ids                   = var.subnet_ids
  security_group_egress_rules  = var.security_group_egress_rules
  tags                         = try(merge(var.tags, each.value.tags), null)
}
