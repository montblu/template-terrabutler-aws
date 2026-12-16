data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_kms_secrets" "all" {
  count = length(local.encrypted_secrets) > 0 ? 1 : 0

  dynamic "secret" {
    for_each = local.encrypted_secrets
    content {
      name    = secret.key
      payload = secret.value
    }
  }
}
