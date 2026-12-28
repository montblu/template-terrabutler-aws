# Defines the KMS master key

resource "aws_kms_key" "secrets" {
  description             = "Master encryption key for secrets"
  deletion_window_in_days = 7
  enable_key_rotation     = "true"

  policy = data.aws_iam_policy_document.kms_secrets.json
}

# Defines the easy access name of the KMS master key

resource "aws_kms_alias" "secrets" {
  name          = "alias/secrets"
  target_key_id = aws_kms_key.secrets.key_id
}
